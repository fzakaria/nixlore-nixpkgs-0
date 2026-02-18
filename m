From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vodozemac-bindings-cpp: init at 0.2.1
Date: Wed, 18 Feb 2026 17:45:18 +0000
Message-ID: <491821.patch.d400d5405288@nixpkgs.nixlore.dev>
In-Reply-To: <491821@nixpkgs.nixlore.dev>
References: <491821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491821/commits/d400d5405288046b35b0b9767606d788c9c973ac
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vo/vodozemac-bindings-cpp/package.nix     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix

diff --git a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
new file mode 100644
index 000000000000..2162086118ae
--- /dev/null
+++ b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cargo,
+  perl,
+  rustPlatform,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vodozemac-bindings-cpp";
+  version = "0.2.1";
+
+  src = fetchgit {
+    url = "https://iron.lily-is.land/diffusion/VB/vodozemac-bindings.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j6s+O3s6xSIZ+6aWI3itVwL4OU4qhoXos1R2NMBrJdo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-RyZGR6VxWH98ujydPFbuzKZil+1pxk4qD6EuaCnN1Y8=";
+  };
+
+  makeFlags = [
+    "-C"
+    "cpp"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    perl
+    rustPlatform.cargoSetupHook
+  ];
+
+  meta = {
+    description = "C++ bindings for the vodozemac cryptographic library.";
+    homepage = "https://iron.lily-is.land/diffusion/VB/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
