From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pnpm_12: init at 12.3.4
Date: Sun, 13 Sep 2026 15:44:23 +0000
Message-ID: <562923.patch.01119bd7415d@nixpkgs.nixlore.dev>
In-Reply-To: <562923@nixpkgs.nixlore.dev>
References: <562923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562923/commits/01119bd7415df642b991a768aba1072558913233
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e351ab90ce70906e787f6de918c2d32715ad9cff)
---
 pkgs/development/tools/pnpm/default.nix      |  11 +-
 pkgs/development/tools/pnpm/generic-rust.nix | 108 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   1 +
 3 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/pnpm/generic-rust.nix

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 27a71f849f8d..3ecf04095eb7 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -56,9 +56,14 @@ let
       version = "11.25.0";
       hash = "sha256-M90HSPJ+eRbE8ci2lDRhmD40U7BrvaYxKmKAEwtIgeU=";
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
@@ -68,6 +73,10 @@ let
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
index 000000000000..48870af49b05
--- /dev/null
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nodejs-slim,
+  rustPackages_1_97,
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
+rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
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
index 772e69d5b3ff..9276a296a5ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2967,6 +2967,7 @@ with pkgs;
     pnpm_10_29_2
     pnpm_10
     pnpm_11
+    pnpm_12
     ;
   pnpm = pnpm_11;
 
