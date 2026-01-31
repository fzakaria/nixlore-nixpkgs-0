From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncrypto: init at 1.1.0
Date: Sat, 31 Jan 2026 22:27:51 +0000
Message-ID: <485755.patch.5988053c141b@nixpkgs.nixlore.dev>
In-Reply-To: <485755@nixpkgs.nixlore.dev>
References: <485755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485755/commits/5988053c141b7c093d7132f3bfb5e3cd84e02a32
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncrypto/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncrypto/package.nix

diff --git a/pkgs/by-name/nc/ncrypto/package.nix b/pkgs/by-name/nc/ncrypto/package.nix
new file mode 100644
index 000000000000..fc1549e4c348
--- /dev/null
+++ b/pkgs/by-name/nc/ncrypto/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gtest,
+  openssl,
+  nix-update-script,
+  stdenv,
+  testers,
+  validatePkgConfig,
+  static ? stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ncrypto";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nodejs";
+    repo = "ncrypto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9lAlIdY1gmzGR6+FldQQjj09e41mvl2V0Lf/iFmeQhU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+  buildInputs = [ openssl ];
+
+  doCheck = true;
+  checkInputs = [ gtest ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))
+    (lib.cmakeBool "NCRYPTO_SHARED_LIBS" true)
+    (lib.cmakeBool "NCRYPTO_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
+  meta = {
+    description = "Library of byte handling functions extracted from Node.js core";
+    homepage = "https://github.com/nodejs/ncrypto";
+    changelog = "https://github.com/nodejs/ncrypto/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "ncrypto" ];
+  };
+})
