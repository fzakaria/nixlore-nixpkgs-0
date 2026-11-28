From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calver: new package
Date: Sat, 28 Nov 2026 05:59:18 +0000
Message-ID: <594457.patch.5486311319b0@nixpkgs.nixlore.dev>
In-Reply-To: <594457@nixpkgs.nixlore.dev>
References: <594457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594457/commits/5486311319b024afedb8b74f8ae62039a63d2203
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calver is a lightweight cli tool for effortless Calendar Versioning increments.
---
 pkgs/by-name/ca/calver/package.nix            | 67 +++++++++++++++++++
 ...ver-use-correct-binary-path-in-tests.patch | 13 ++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ca/calver/package.nix
 create mode 100644 pkgs/by-name/ca/calver/patches/calver-use-correct-binary-path-in-tests.patch

diff --git a/pkgs/by-name/ca/calver/package.nix b/pkgs/by-name/ca/calver/package.nix
new file mode 100644
index 000000000000..91d8968f6a29
--- /dev/null
+++ b/pkgs/by-name/ca/calver/package.nix
@@ -0,0 +1,67 @@
+{
+  fetchFromGitLab,
+  lib,
+  libgit2,
+  openssl,
+  pkg-config,
+  replaceVars,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "calver";
+
+  version = "1.1.12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "op_so";
+    repo = "calver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256:0qj2r7049kw990iaz2i4gkyzhcb04i3by1h0z2js9hpfzrv7kqbn";
+  };
+
+  postPatch = ''
+    sed -i -e "s/0\.0\.0/${finalAttrs.version}/g" Cargo.toml
+  '';
+
+  cargoHash = "sha256-Vlidrwp8m/bmq4nPNUEQNl2Wh5Mh0sHFzFmucQmqdd4=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  doInstallCheck = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+  ];
+
+  patches = [
+    (replaceVars ./patches/calver-use-correct-binary-path-in-tests.patch {
+      target_triple = stdenv.hostPlatform.rust.rustcTarget;
+    })
+  ];
+
+  checkFlags = [
+    "RUST_BACKTRACE=0"
+  ];
+
+  meta = {
+    description = "A lightweight cli tool for effortless Calendar Versioning increments.";
+    homepage = "https://gitlab.com/op_so/projects/calver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      vpayno
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "calver";
+  };
+})
diff --git a/pkgs/by-name/ca/calver/patches/calver-use-correct-binary-path-in-tests.patch b/pkgs/by-name/ca/calver/patches/calver-use-correct-binary-path-in-tests.patch
new file mode 100644
index 000000000000..74aac3647a46
--- /dev/null
+++ b/pkgs/by-name/ca/calver/patches/calver-use-correct-binary-path-in-tests.patch
@@ -0,0 +1,13 @@
+diff --git a/src/main.rs b/src/main.rs
+index ca9e549..40c0468 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -657,7 +657,7 @@ mod integration_tests {
+     use std::process::Command;
+ 
+     fn run_calver_command(args: &[&str]) -> (String, String, i32) {
+-        let output = Command::new("target/debug/calver")
++        let output = Command::new("target/@target_triple@/release/calver")
+             .args(args)
+             .output()
+             .expect("Failed to execute calver command");
