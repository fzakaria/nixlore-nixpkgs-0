From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] corrade: init
Date: Wed, 04 Nov 2026 13:26:51 +0000
Message-ID: <583190.patch.ab3b046b8051@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/ab3b046b8051cc9b05241713c8d0741f28bc2f81
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrade/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/co/corrade/package.nix

diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
new file mode 100644
index 000000000000..8f6b69c79240
--- /dev/null
+++ b/pkgs/by-name/co/corrade/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "corrade";
+  version = "0.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mosra";
+    repo = "corrade";
+    # 20 year anniversary commit
+    rev = "2b7251d8bd8833a12f0d9b8deffca7a290340d3c";
+    hash = "sha256-Jm11HY+Hyyf8KG4ET9IC2hEn1jLv0e4SZGo8dA5PYO8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [ ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "CORRADE_BUILD_TESTS" true)
+  ];
+
+  doCheck = true;
+  postPatch = ''
+    # Helper function to skip tests in the root-privileged Nix sandbox
+    skip_test() {
+      substituteInPlace "$1" \
+        --replace-fail "void $2() {" "void $2() { CORRADE_SKIP(\"Skipped in Nix sandbox\");"
+    }
+
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::mapWriteNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::copyWriteNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::writeNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::appendNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::mkpathNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::moveDestinationNoPermission
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::configurationDir
+    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::home
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::mapWriteNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::copyWriteNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::writeNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::appendNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::configurationDirectory
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::moveDestinationNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::makeNoPermission
+    skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::homeDirectory
+    skip_test src/Corrade/PluginManager/Test/ManagerTest.cpp ManagerTest::pluginDirectoryNotReadable
+  '';
+  # or instead of the postPatch above, maybe it makes sense to do
+  # preCheck = ''
+  # export HOME=/root
+  # '';
+
+  meta = with lib; {
+    description = "C++11 multiplatform utility library ";
+    homepage = "https://github.com/msora/corrade";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arntanguy ];
+    platforms = platforms.all;
+  };
+}
