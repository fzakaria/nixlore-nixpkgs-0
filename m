From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merve: init at 1.0.1
Date: Mon, 02 Feb 2026 18:34:18 +0000
Message-ID: <486355.patch.494442c82d8c@nixpkgs.nixlore.dev>
In-Reply-To: <486355@nixpkgs.nixlore.dev>
References: <486355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486355/commits/494442c82d8c1deb6b681bfb3dc309131d4a8b4b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merve/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/me/merve/package.nix

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
new file mode 100644
index 000000000000..64b60cf0b55f
--- /dev/null
+++ b/pkgs/by-name/me/merve/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  simdutf,
+  gtest,
+  nix-update-script,
+  stdenv,
+  testers,
+  validatePkgConfig,
+  static ? stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "merve";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "nodejs";
+    repo = "merve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IqUpvnrbnsXlI//xRLbcseMFVLQrwdDCyW1oud3+Ekk=";
+  };
+
+  doCheck = true;
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))
+    (lib.cmakeBool "MERVE_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "MERVE_USE_SIMDUTF" true)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+  buildInputs = [
+    simdutf
+  ];
+  checkInputs = [
+    gtest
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
+    description = "Lexer to extract named exports via analysis from CommonJS modules";
+    homepage = "https://github.com/nodejs/merve";
+    changelog = "https://github.com/nodejs/merve/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "merve" ];
+  };
+})
