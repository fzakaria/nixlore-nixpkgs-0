From: "Conor" <conorbhoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mlspp: init at 0.1.0-unstable-2026-04-13
Date: Sun, 10 May 2026 19:33:52 +0000
Message-ID: <518817.patch.585d7aac8462@nixpkgs.nixlore.dev>
In-Reply-To: <518817@nixpkgs.nixlore.dev>
References: <518817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518817/commits/585d7aac8462c4073985f2f7e80d5393b3204e71
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlspp/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ml/mlspp/package.nix

diff --git a/pkgs/by-name/ml/mlspp/package.nix b/pkgs/by-name/ml/mlspp/package.nix
new file mode 100644
index 000000000000..6229d0721ac3
--- /dev/null
+++ b/pkgs/by-name/ml/mlspp/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nlohmann_json,
+  openssl,
+}:
+
+stdenv.mkDerivation {
+  pname = "mlspp";
+  version = "0.1.0-unstable-2026-04-13";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cisco";
+    repo = "mlspp";
+    rev = "92aaa4134fa45ec39957a7c81a342401fba7feb2";
+    hash = "sha256-HElw0fvL7ClDSXBDYRw1qcPw73oWvbMfi7skQokyftY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    nlohmann_json
+    openssl
+  ];
+
+  cmakeFlags = [
+    "-DMLS_CXX_NAMESPACE=mlspp"
+    "-DBUILD_TESTS=OFF"
+
+    # Fix build as all warnings are treated as errors
+    "-DCMAKE_CXX_FLAGS=-Wno-error=maybe-uninitialized"
+  ];
+
+  meta = {
+    description = "Messaging Layer Security (MLS) protocol implementation";
+    homepage = "https://github.com/cisco/mlspp";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ choco98 ];
+    platforms = lib.platforms.linux;
+  };
+}
