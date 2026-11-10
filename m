From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwt-cpp: init at 0.7.2
Date: Tue, 10 Nov 2026 15:35:33 +0000
Message-ID: <586186.patch.7c3dfd4ef4c1@nixpkgs.nixlore.dev>
In-Reply-To: <586186@nixpkgs.nixlore.dev>
References: <586186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586186/commits/7c3dfd4ef4c1286877f3861f831684d32bf8ab17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 6d742fa1006ceb45908cb23d44324d35394ff436)
---
 pkgs/by-name/jw/jwt-cpp/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/jw/jwt-cpp/package.nix

diff --git a/pkgs/by-name/jw/jwt-cpp/package.nix b/pkgs/by-name/jw/jwt-cpp/package.nix
new file mode 100644
index 000000000000..0227ee1a422b
--- /dev/null
+++ b/pkgs/by-name/jw/jwt-cpp/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+  nlohmann_json,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jwt-cpp";
+  version = "0.7.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Thalhammer";
+    repo = "jwt-cpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jzxK21mc7M6+ozxLo5KCqb7A/6gLWNaim5/UC7kZqHE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [
+    openssl
+    nlohmann_json
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "JWT_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "JWT_DISABLE_PICOJSON" true)
+    (lib.cmakeFeature "JWT_CMAKE_FILES_INSTALL_DIR" "lib/cmake/jwt-cpp")
+  ];
+
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    moduleNames = [ "jwt-cpp" ];
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Header-only C++ library for creating and validating JSON Web Tokens";
+    homepage = "https://github.com/Thalhammer/jwt-cpp";
+    changelog = "https://github.com/Thalhammer/jwt-cpp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.unix;
+  };
+})
