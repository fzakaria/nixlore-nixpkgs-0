From: "gimura" <gimura0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csol: init at 1.6.0
Date: Sat, 30 May 2026 21:39:04 +0000
Message-ID: <526134.patch.6461881643b0@nixpkgs.nixlore.dev>
In-Reply-To: <526134@nixpkgs.nixlore.dev>
References: <526134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526134/commits/6461881643b0bb6a96df575d733e9ccd20ad157c
X-GitHub-Login: gimura2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csol/package.nix            | 52 +++++++++++++++++++++
 pkgs/by-name/cs/csol/replace-etc-path.patch | 15 ++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/cs/csol/package.nix
 create mode 100644 pkgs/by-name/cs/csol/replace-etc-path.patch

diff --git a/pkgs/by-name/cs/csol/package.nix b/pkgs/by-name/cs/csol/package.nix
new file mode 100644
index 000000000000..501aa1489ecc
--- /dev/null
+++ b/pkgs/by-name/cs/csol/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  ncurses,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csol";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "nielssp";
+    repo = "csol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EWQL63xE6Z7npXH5ht5KYtQaPrDwuPe2ZhmHrvYIAu8=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  patches = [ ./replace-etc-path.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+  buildInputs = [ ncurses ];
+
+  postFixup = ''
+    wrapProgram $out/bin/csol \
+      --add-flags "-c $out/etc/xdg/csol/csolrc"
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "A small collection of solitaire/patience games (Klondike, FreeCell, Spider, Yukon, etc.) to play in the terminal";
+    license = lib.licenses.mit;
+    homepage = "https://nielssp.dk/csol";
+    changelog = "https://github.com/nielssp/csol/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ gimura ];
+    mainProgram = "csol";
+  };
+})
diff --git a/pkgs/by-name/cs/csol/replace-etc-path.patch b/pkgs/by-name/cs/csol/replace-etc-path.patch
new file mode 100644
index 000000000000..b66595a40f11
--- /dev/null
+++ b/pkgs/by-name/cs/csol/replace-etc-path.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6c17703..70896f7 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -21,7 +21,7 @@ add_executable(csol ${SRC_LIST} csolrc)
+ target_link_libraries(csol ${CURSES_LIBRARIES})
+ 
+ install(TARGETS csol DESTINATION bin COMPONENT binaries)
+-install(FILES "${CMAKE_BINARY_DIR}/csolrc" DESTINATION /etc/xdg/csol COMPONENT config)
+-install(DIRECTORY "${CMAKE_BINARY_DIR}/themes" DESTINATION /etc/xdg/csol COMPONENT config)
+-install(DIRECTORY "${CMAKE_BINARY_DIR}/games" DESTINATION /etc/xdg/csol COMPONENT config)
++install(FILES "${CMAKE_BINARY_DIR}/csolrc" DESTINATION etc/xdg/csol COMPONENT config)
++install(DIRECTORY "${CMAKE_BINARY_DIR}/themes" DESTINATION etc/xdg/csol COMPONENT config)
++install(DIRECTORY "${CMAKE_BINARY_DIR}/games" DESTINATION etc/xdg/csol COMPONENT config)
+ install(FILES "${PROJECT_SOURCE_DIR}/doc/csol.6" DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man6)
