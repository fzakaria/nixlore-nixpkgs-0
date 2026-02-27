From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [Backport release-25.11] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 11:16:19 +0000
Message-ID: <494692.patch.97b45e0eb2e5@nixpkgs.nixlore.dev>
In-Reply-To: <494692@nixpkgs.nixlore.dev>
References: <494692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494692/commits/97b45e0eb2e5cd68e8deac7b8cddacc0a960465a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

migrated from ngi-nix/ngipkgs

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 093d78df58f5cae2df05c07df17d3acfd3a48e05)
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/repath-studio.nix             | 64 +++++++++++++++
 pkgs/by-name/re/repath-studio/package.nix | 99 ++++++++++++-----------
 3 files changed, 116 insertions(+), 48 deletions(-)
 create mode 100644 nixos/tests/repath-studio.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dc279d61c0d4..f4bc6dd91bc2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1346,6 +1346,7 @@ in
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
   refind = runTest ./refind.nix;
   renovate = runTest ./renovate.nix;
+  repath-studio = runTest ./repath-studio.nix;
   replace-dependencies = handleTest ./replace-dependencies { };
   reposilite = runTest ./reposilite.nix;
   restartByActivationScript = runTest ./restart-by-activation-script.nix;
diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
new file mode 100644
index 000000000000..15242fdedc88
--- /dev/null
+++ b/nixos/tests/repath-studio.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "Repath Studio";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        imports = [
+          # enable graphical session + users (alice, bob)
+          ./common/x11.nix
+          ./common/user-account.nix
+        ];
+
+        services.xserver.enable = true;
+        test-support.displayManager.auto.user = "alice";
+
+        environment.systemPackages = with pkgs; [
+          xdotool
+          repath-studio
+        ];
+
+        # electron application, give more memory
+        virtualisation.memorySize = 4096;
+      };
+  };
+
+  enableOCR = true;
+
+  # Debug interactively with:
+  # - nix run .#nixosTests.repath-studio.driverInteractive -L
+  # - start_all()/run_tests()
+  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
+  interactive.sshBackdoor.enable = true;
+
+  testScript = /* python */ ''
+    start_all()
+
+    machine.wait_for_x()
+    machine.succeed("env DISPLAY=:0 sudo -u alice repath-studio &> /tmp/repath.log &")
+    machine.wait_for_text(r"(Welcome|Repath|Studio)") # initial telemetry prompt
+
+    machine.screenshot("Repath-Studio-GUI-Welcome")
+    machine.send_key("kp_enter") # OK
+
+    # sleep is required it needs time to dismiss the dialog
+    machine.sleep(2)
+    machine.send_key("ctrl-shift-s")
+    machine.sleep(2)
+    machine.send_chars("/tmp/saved.rps\n")
+    machine.sleep(2)
+    print(machine.succeed("cat /tmp/saved.rps"))
+    assert "${pkgs.repath-studio.version}" in machine.succeed("cat /tmp/saved.rps")
+
+    machine.screenshot("Repath-Studio-GUI")
+  '';
+
+  meta.maintainers = lib.teams.ngi.members;
+}
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index ebf0e5855aa3..2fe1a2dcfdd3 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -17,6 +17,8 @@
   replaceVars,
 
   vulkan-loader,
+
+  nixosTests,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
@@ -67,53 +69,6 @@ buildNpmPackage (finalAttrs: {
       --replace-fail ":shadow-git-inject/version" '"v${finalAttrs.version}"'
   '';
 
-  passthru = {
-    # this was taken and adapted from "logseq" package's nixpkgs derivation
-    mavenRepo = stdenv.mkDerivation {
-      name = "repath-studio-${finalAttrs.version}-maven-deps";
-      inherit (finalAttrs) src patches;
-
-      nativeBuildInputs = [ clojure ];
-
-      buildPhase = ''
-        runHook preBuild
-
-        export HOME="$(mktemp -d)"
-        mkdir -p "$out"
-
-        # -P       -> resolve all normal deps
-        # -M:alias -> resolve extra-deps of the listed aliases
-        clj -Sdeps "{:mvn/local-repo \"$out\"}" -P -M:dev:cljs
-
-        runHook postBuild
-      '';
-
-      # copied from buildMavenPackage
-      # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-      installPhase = ''
-        runHook preInstall
-
-        find $out -type f \( \
-          -name \*.lastUpdated \
-          -o -name resolver-status.properties \
-          -o -name _remote.repositories \) \
-          -delete
-
-        runHook postInstall
-      '';
-
-      dontFixup = true;
-
-      outputHash = "sha256-ytS7JiQUC7U0vxuQddxQfDnm0Pt4stkRBfiIlbOpeTk=";
-      outputHashMode = "recursive";
-      outputHashAlgo = "sha256";
-    };
-
-    clojureWithCache = writeShellScriptBin "clojure" ''
-      exec ${lib.getExe' clojure "clojure"} -Sdeps '{:mvn/local-repo "${finalAttrs.passthru.mavenRepo}"}' "$@"
-    '';
-  };
-
   buildPhase = ''
     runHook preBuild
 
@@ -189,7 +144,55 @@ buildNpmPackage (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    # this was taken and adapted from "logseq" package's nixpkgs derivation
+    mavenRepo = stdenv.mkDerivation {
+      name = "repath-studio-${finalAttrs.version}-maven-deps";
+      inherit (finalAttrs) src patches;
+
+      nativeBuildInputs = [ clojure ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        export HOME="$(mktemp -d)"
+        mkdir -p "$out"
+
+        # -P       -> resolve all normal deps
+        # -M:alias -> resolve extra-deps of the listed aliases
+        clj -Sdeps "{:mvn/local-repo \"$out\"}" -P -M:dev:cljs
+
+        runHook postBuild
+      '';
+
+      # copied from buildMavenPackage
+      # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+      installPhase = ''
+        runHook preInstall
+
+        find $out -type f \( \
+          -name \*.lastUpdated \
+          -o -name resolver-status.properties \
+          -o -name _remote.repositories \) \
+          -delete
+
+        runHook postInstall
+      '';
+
+      dontFixup = true;
+
+      outputHash = "sha256-ytS7JiQUC7U0vxuQddxQfDnm0Pt4stkRBfiIlbOpeTk=";
+      outputHashMode = "recursive";
+      outputHashAlgo = "sha256";
+    };
+
+    clojureWithCache = writeShellScriptBin "clojure" ''
+      exec ${lib.getExe' clojure "clojure"} -Sdeps '{:mvn/local-repo "${finalAttrs.passthru.mavenRepo}"}' "$@"
+    '';
+
+    updateScript = ./update.sh;
+    tests = { inherit (nixosTests) repath-studio; };
+  };
 
   meta = {
     changelog = "https://github.com/repath-studio/repath-studio/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
