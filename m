From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ale: init at 1.3.0
Date: Fri, 06 Nov 2026 23:30:37 +0000
Message-ID: <584200.patch.7f22a4f45b91@nixpkgs.nixlore.dev>
In-Reply-To: <584200@nixpkgs.nixlore.dev>
References: <584200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584200/commits/7f22a4f45b91f560d8102cd9df1fb46441ca8c3b
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/al/ale/package.nix | 83 +++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/al/ale/package.nix

diff --git a/pkgs/by-name/al/ale/package.nix b/pkgs/by-name/al/ale/package.nix
new file mode 100644
index 000000000000..923df5b5922f
--- /dev/null
+++ b/pkgs/by-name/al/ale/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  eigen,
+  gtest,
+  nlohmann_json,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ale";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "DOI-USGS";
+    repo = "ale";
+    tag = finalAttrs.version;
+    hash = "sha256-XoBTwTwRex8UuKfe/09FlG1zEO8dzM6yN4TJd0PPr80=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Both merged after 1.3.0; drop with the next release.
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/DOI-USGS/ale/commit/cec74858266c3057e2c1bcd99d6324a581c26d95.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-FRsHXzrWfpxiXtvxfNbRb6JsskbjqvWyr7iN15JH/W0=";
+    })
+    (fetchpatch {
+      url = "https://github.com/DOI-USGS/ale/commit/f4ee48bdb7598eadc8f50e05203eac6e0ae8fa9d.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-0A4Bbbt+KxYBTqcAIUMv6zoayuqzlV6jwGgkaYgV4kc=";
+    })
+  ];
+
+  postPatch = ''
+    cat > cmake/gtest.cmake <<EOF
+    find_package(GTest REQUIRED)
+    add_library(gtest ALIAS GTest::gtest)
+    add_library(gmock ALIAS GTest::gmock)
+    EOF
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ eigen ];
+
+  propagatedBuildInputs = [ nlohmann_json ];
+
+  checkInputs = [ gtest ];
+
+  cmakeFlags = [
+    # ale::load() needs the Python ale module.
+    (lib.cmakeBool "ALE_BUILD_LOAD" false)
+    (lib.cmakeBool "ALE_BUILD_DOCS" false)
+    (lib.cmakeBool "ALE_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "ale" ];
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Abstraction Layer for Ephemerides: position and rotation interpolation for planetary sensor models";
+    homepage = "https://github.com/DOI-USGS/ale";
+    changelog = "https://github.com/DOI-USGS/ale/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    platforms = lib.platforms.unix;
+  };
+})
