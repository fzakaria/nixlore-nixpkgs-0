From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: init at 0.3.7
Date: Fri, 30 Jan 2026 14:15:39 +0000
Message-ID: <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
In-Reply-To: <485345@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345/commits/8a17a1cd0b2432ebe01892cc3f8ae55bc448bc78
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bichon/build-script-commit-hash.patch  |  20 ++++
 pkgs/by-name/bi/bichon/package.nix            | 113 ++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/bi/bichon/build-script-commit-hash.patch
 create mode 100644 pkgs/by-name/bi/bichon/package.nix

diff --git a/pkgs/by-name/bi/bichon/build-script-commit-hash.patch b/pkgs/by-name/bi/bichon/build-script-commit-hash.patch
new file mode 100644
index 000000000000..efacf72140f7
--- /dev/null
+++ b/pkgs/by-name/bi/bichon/build-script-commit-hash.patch
@@ -0,0 +1,20 @@
+diff --git a/build.rs b/build.rs
+index ef46b47..eefbb17 100644
+--- a/build.rs
++++ b/build.rs
+@@ -1,14 +1,7 @@
+ use std::{io::Result, process::Command};
+ 
+ fn main() -> Result<()> {
+-    let output = Command::new("git")
+-        .args(&["rev-parse", "--short", "HEAD"])
+-        .output()
+-        .expect("Failed to get git commit hash");
+-    let git_hash = String::from_utf8(output.stdout)
+-        .expect("Invalid UTF-8")
+-        .trim()
+-        .to_string();
++    let git_hash = std::fs::read_to_string("COMMIT_HASH").unwrap();
+     println!("cargo:rustc-env=GIT_HASH={}", git_hash);
+     Ok(())
+ }
diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
new file mode 100644
index 000000000000..aca0157c3e23
--- /dev/null
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  rustPlatform,
+  openssl,
+  pkgconf,
+  git,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bichon";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "rustmailer";
+    repo = "bichon";
+    tag = finalAttrs.version;
+    hash = "sha256-uJ2Ideu9phiHv8d7wSPu59tiH4wntDSGWL/sFUilD70=";
+    # Bichon insists on running retrieving the Git hash in its build script.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/COMMIT_HASH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  patches = [
+    ./build-script-commit-hash.patch
+  ];
+
+  cargoHash = "sha256-l11G3x7ZiInptez9KrGNf685eyxwjqePGbQiQxCkwNI=";
+
+  nativeBuildInputs = [
+    pkgconf
+    git
+  ];
+
+  buildInputs = [ openssl ];
+
+  bichon-web = stdenvNoCC.mkDerivation (finalAttrs': {
+    pname = "${finalAttrs.pname}-web";
+    inherit (finalAttrs) src version;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_10
+    ];
+
+    sourceRoot = "${finalAttrs.src.name}/web";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs')
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      pnpm = pnpm_10;
+      fetcherVersion = 3;
+      hash = "sha256-T7Y9QLO6ruPQ6eRqTq7NeSPkp4oBOjgd/U3PXbYzRuk=";
+    };
+
+    postBuild = ''
+      pnpm build
+    '';
+
+    installPhase = ''
+      cp -r dist $out
+    '';
+  });
+
+  preBuild = ''
+    mkdir -p web/dist
+    cp -r ${finalAttrs.bichon-web}/* web/dist
+  '';
+
+  # As of 0.3.7, tests are failing due to upstream bugs (unrelated to nixpkgs)
+  doCheck = false;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/bichon";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "bichon-web"
+    ];
+  };
+
+  meta = {
+    description = "A lightweight, high-performance Rust email archiver with WebUI";
+    homepage = "https://github.com/rustmailer/bichon";
+    mainProgram = "bichon";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      tmarkus
+    ];
+  };
+})
