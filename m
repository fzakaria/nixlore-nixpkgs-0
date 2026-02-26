From: "marcbull" <31337222+marcbull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kellnr6: init at 6.0.3
Date: Thu, 26 Feb 2026 08:33:10 +0000
Message-ID: <494291.patch.d479c0e458b7@nixpkgs.nixlore.dev>
In-Reply-To: <494291@nixpkgs.nixlore.dev>
References: <494291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494291/commits/d479c0e458b7af9eae249c48667392be109a3080
X-GitHub-Login: marcbull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kellnr6/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ke/kellnr6/package.nix

diff --git a/pkgs/by-name/ke/kellnr6/package.nix b/pkgs/by-name/ke/kellnr6/package.nix
new file mode 100644
index 000000000000..18b8f519e41e
--- /dev/null
+++ b/pkgs/by-name/ke/kellnr6/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+  cmake,
+  pkg-config,
+  openssl,
+  libiconv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kellnr6";
+  version = "6.0.3";
+
+  src = fetchCrate {
+    inherit version;
+    pname = "kellnr";
+    hash = "sha256-Eo3KhmX6BCL+Cc0eKMMJKAuDv/LTWnczIQGl+eJInAE=";
+  };
+
+  cargoHash = "sha256-PNWJjM++88FDH1HV/XVh1ruQnRsMNJr+IJiiUn6PYM0=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl.dev
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
+  OPENSSL_DIR = "${openssl.dev}";
+  OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";
+  OPENSSL_LIB_DIR = "${openssl.out}/lib";
+  OPENSSL_NO_VENDOR = "1";
+
+  meta = {
+    description = "Host your private Rust crates on your own infrastructure. Full control. Complete privacy. Zero dependencies on external services.";
+    mainProgram = "kellnr";
+    homepage = "kellnr.io";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = [ ];
+  };
+}
