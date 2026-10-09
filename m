From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rapids-logger: init at 0.2.3
Date: Fri, 09 Oct 2026 02:31:50 +0000
Message-ID: <571958.patch.72b1e3be5f27@nixpkgs.nixlore.dev>
In-Reply-To: <571958@nixpkgs.nixlore.dev>
References: <571958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571958/commits/72b1e3be5f2725d0db99b091cff92b32df8bd06c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ra/rapids-logger/package.nix | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapids-logger/package.nix

diff --git a/pkgs/by-name/ra/rapids-logger/package.nix b/pkgs/by-name/ra/rapids-logger/package.nix
new file mode 100644
index 000000000000..32975fcce031
--- /dev/null
+++ b/pkgs/by-name/ra/rapids-logger/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  rapids-cmake,
+  spdlog,
+  gtest,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rapids-logger";
+  version = "0.2.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rapidsai";
+    repo = "rapids-logger";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yRvO/+SCJThzYvYrt0ZudJojFUfO21OlEIy5G4HjtJ0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    rapids-cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CPM_spdlog_SOURCE" spdlog.src.outPath)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
+  ];
+
+  doCheck = true;
+
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  meta = {
+    description = "ABI-stable logging library for RAPIDS, wrapping spdlog";
+    homepage = "https://github.com/rapidsai/rapids-logger";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    cmakeConfigModules = [ "rapids_logger" ];
+    platforms = lib.platforms.linux;
+  };
+})
