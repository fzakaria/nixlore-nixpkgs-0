From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kellnr: init at 6.5.0
Date: Mon, 29 Jun 2026 12:50:44 +0000
Message-ID: <536645.patch.d274ab0f4617@nixpkgs.nixlore.dev>
In-Reply-To: <536645@nixpkgs.nixlore.dev>
References: <536645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536645/commits/d274ab0f4617428efc2ee89dce11965c572fc63d
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: marcbull <31337222+marcbull@users.noreply.github.com>
---
 pkgs/by-name/ke/kellnr/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ke/kellnr/package.nix

diff --git a/pkgs/by-name/ke/kellnr/package.nix b/pkgs/by-name/ke/kellnr/package.nix
new file mode 100644
index 000000000000..48a2236dbbe6
--- /dev/null
+++ b/pkgs/by-name/ke/kellnr/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  pkg-config,
+  openssl,
+  libiconv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kellnr";
+  version = "6.5.0";
+
+  src = fetchFromGitHub {
+    owner = "kellnr";
+    repo = "kellnr";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aBPLEZBRJ1DkmpBmqhhk7lAyfx9dN5vtwNcRhCtJEZg=";
+  };
+
+  cargoHash = "sha256-+41c4g5Ua7kLvO0Tv02W4C1wrqvbgy+D0Dppczw6ONk=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl.dev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  OPENSSL_DIR = "${openssl.dev}";
+  OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";
+  OPENSSL_LIB_DIR = "${openssl.out}/lib";
+  OPENSSL_NO_VENDOR = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--url=https://github.com/kellnr/kellnr" ];
+  };
+
+  meta = {
+    description = "Open-source Rust registry for crates";
+    longDescription = ''
+      Host your private Rust crates on your own infrastructure.
+      Full control. Complete privacy. Zero dependencies on external services.
+    '';
+    homepage = "https://kellnr.io";
+    changelog = "https://github.com/kellnr/kellnr/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "kellnr";
+  };
+})
