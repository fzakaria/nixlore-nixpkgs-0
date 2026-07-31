From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pnpm_12: init at 12.3.4
Date: Fri, 31 Jul 2026 02:21:42 +0000
Message-ID: <547612.patch.e351ab90ce70@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612/commits/e351ab90ce70906e787f6de918c2d32715ad9cff
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix      |  11 +-
 pkgs/development/tools/pnpm/generic-rust.nix | 108 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   1 +
 3 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/pnpm/generic-rust.nix

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index b8a5e914c232..6748d496fdcc 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -48,9 +48,14 @@ let
       version = "11.22.0";
       hash = "sha256-V6l+byOj+v/AMVOk74x3CgVSYSuGQK6+Ob/dV1TQ69w=";
     };
+    "12" = {
+      version = "12.3.4";
+      srcHash = "sha256-EAF5ZeABBX4Wdn08OVria9zKcTIJ8i9EIjb9gsaCAo4=";
+      cargoHash = "sha256-I54W1Ig6mn3/BsBiL5qc8aUZmSY2IGEY2QSXG0V1W1w=";
+    };
   };
 
-  callPnpm =
+  callPnpmNode =
     variant:
     callPackage ./generic.nix (
       variant
@@ -60,6 +65,10 @@ let
       }
     );
 
+  callPnpmRust = callPackage ./generic-rust.nix;
+
+  callPnpm = variant: if variant ? cargoHash then callPnpmRust variant else callPnpmNode variant;
+
   mkPnpm = versionSuffix: variant: nameValuePair "pnpm_${versionSuffix}" (callPnpm variant);
 in
 mapAttrs' mkPnpm variants
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
new file mode 100644
index 000000000000..e0fc23def387
--- /dev/null
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nodejs-slim,
+  rustPlatform,
+  stdenv,
+  testers,
+  tests,
+  writeScript,
+
+  version,
+  srcHash,
+  cargoHash,
+  knownVulnerabilities ? [ ],
+}:
+let
+  majorVersion = lib.versions.major version;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pnpm";
+  inherit version cargoHash;
+
+  src = fetchFromGitHub {
+    owner = "pnpm";
+    repo = "pnpm";
+    tag = "v${version}";
+    hash = srcHash;
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  cargoBuildFlags = [
+    "--bin=pnpm"
+  ];
+
+  postInstall = ''
+    makeWrapper "$out"/bin/pnpm "$out"/bin/pnpx \
+      --add-flag "dlx"
+
+    ln -s "$out"/bin/pnpm "$out"/bin/pn
+    ln -s "$out"/bin/pnpx "$out"/bin/pnx
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    "$out"/bin/pnpm completion bash > pnpm.bash
+    "$out"/bin/pnpm completion fish > pnpm.fish
+    "$out"/bin/pnpm completion zsh > pnpm.zsh
+    installShellCompletion pnpm.{bash,fish,zsh}
+  '';
+
+  passthru = {
+    inherit majorVersion nodejs-slim;
+
+    tests = {
+      inherit (tests) pnpm;
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+    };
+
+    updateScript = writeScript "pnpm-update-script" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell --pure --keep GITHUB_TOKEN -i bash -p curl cacert jq nix-update git
+      set -eou pipefail
+
+      curl_github() {
+        curl -L ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$@"
+      }
+
+      latestTag=$(
+        curl_github https://api.github.com/repos/pnpm/pnpm/releases?per_page=100 | \
+        jq -r --arg major "v${majorVersion}" \
+          '[.[] | select(.tag_name | startswith($major)) | select(.prerelease == false)][0].tag_name'
+      )
+
+      # Exit if there is no tag with this major version
+      if [ "$latestTag" = "null" ]; then
+        echo "No releases starting with v${majorVersion}"
+        exit 0
+      fi
+
+      latestVersion="''${latestTag#v}"
+
+      nix-update pnpm_${majorVersion} --version="$latestVersion" --override-filename=./pkgs/development/tools/pnpm/default.nix
+    '';
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Tests take way too long to run
+  doCheck = false;
+
+  meta = {
+    description = "Fast, disk space efficient package manager for JavaScript";
+    homepage = "https://pnpm.io/";
+    changelog = "https://github.com/pnpm/pnpm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      gepbird
+    ];
+    mainProgram = "pnpm";
+    inherit knownVulnerabilities;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 291cd92075ad..946bf1e7c3bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2736,6 +2736,7 @@ with pkgs;
     pnpm_10_34_0
     pnpm_10
     pnpm_11
+    pnpm_12
     ;
   pnpm = pnpm_11;
 
