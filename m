From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copybara: add Darwin install check and migration test
Date: Fri, 20 Nov 2026 13:21:20 +0000
Message-ID: <590858.patch.b1733209ed3c@nixpkgs.nixlore.dev>
In-Reply-To: <590858@nixpkgs.nixlore.dev>
References: <590858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590858/commits/b1733209ed3c5f14125a37f47ae201e4a43d2216
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the version check on Darwin with a temporary Java user home, and add a folder migration passthru test.
---
 pkgs/by-name/co/copybara/package.nix | 35 ++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
index 86544fda8ed5..32667a75179b 100644
--- a/pkgs/by-name/co/copybara/package.nix
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -11,6 +11,7 @@
   which,
   versionCheckHook,
   nix-update-script,
+  runCommand,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "copybara";
@@ -52,11 +53,41 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+  doInstallCheck = true;
+  # java takes user.home from passwd (/var/empty in the darwin sandbox), not $HOME
+  preInstallCheck = ''
+    export HOME=$TMPDIR
+    export JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
+  '';
+  # string, not list: with __structuredAttrs versionCheckHook only reads the first array element
+  versionCheckKeepEnvironment = "HOME JAVA_TOOL_OPTIONS";
   versionCheckProgramArg = "version";
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.folder-migration =
+      runCommand "copybara-test-folder-migration" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+        ''
+          export HOME=$TMPDIR
+          # java takes user.home from passwd, not $HOME
+          export JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
+          mkdir origin
+          echo "hello foo" > origin/file.txt
+          cat > copy.bara.sky <<'SKY'
+          core.workflow(
+              name = "default",
+              origin = folder.origin(),
+              destination = folder.destination(),
+              authoring = authoring.overwrite("Test <test@example.com>"),
+              transformations = [core.replace(before = "foo", after = "bar")],
+          )
+          SKY
+          copybara migrate copy.bara.sky default "$PWD/origin" --folder-dir dest
+          grep -qx "hello bar" dest/file.txt
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Tool for transforming and moving code between repositories";
