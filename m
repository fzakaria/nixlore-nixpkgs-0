From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] folly: add patch to install the test certificates
Date: Fri, 12 Sep 2025 20:53:22 +0000
Message-ID: <442473.patch.84d47ed869dd@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473/commits/84d47ed869dde53a3631375ab1e4dda9d00c6942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/install-test-certs.patch | 18 ++++++++++++++++++
 pkgs/by-name/fo/folly/package.nix              |  5 +++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/fo/folly/install-test-certs.patch

diff --git a/pkgs/by-name/fo/folly/install-test-certs.patch b/pkgs/by-name/fo/folly/install-test-certs.patch
new file mode 100644
index 000000000000..59b981d2dbd8
--- /dev/null
+++ b/pkgs/by-name/fo/folly/install-test-certs.patch
@@ -0,0 +1,18 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ecc11a7961..67a2b82b4b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -489,8 +489,12 @@
+   ${FOLLY_DIR}/test/DeterministicSchedule.cpp
+   ${FOLLY_DIR}/json/JsonTestUtil.cpp
+ )
++auto_sources(test_certs "*.pem" "${FOLLY_DIR}/io/async/test/certs")
++install(FILES ${test_certs}
++  DESTINATION "${LIB_INSTALL_DIR}/folly/test-certs"
++)
+ target_compile_definitions(folly_test_util PUBLIC
+-  FOLLY_CERTS_DIR="${FOLLY_DIR}/io/async/test/certs"
++  FOLLY_CERTS_DIR="${LIB_INSTALL_DIR}/folly/test-certs"
+ )
+ set_property(TARGET folly_test_util PROPERTY VERSION ${PACKAGE_VERSION})
+ target_link_libraries(folly_test_util
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 48a04df5ce1f..cce2c4aee1c9 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -129,6 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseNinjaCheck = true;
 
   patches = [
+    # Install the certificate files used by `libfolly_test_util` rather
+    # than leaving a dangling reference to the build directory in the
+    # `dev` output’s CMake files.
+    ./install-test-certs.patch
+
     # The base template for std::char_traits has been removed in LLVM 19
     # https://releases.llvm.org/19.1.0/projects/libcxx/docs/ReleaseNotes.html
     ./char_traits.patch
