From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] web-eid-app: move to by-name
Date: Sat, 31 Jan 2026 21:26:47 +0000
Message-ID: <485734.patch.e6b1c1cd5b8a@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/e6b1c1cd5b8afc84c4ecea2761253cabc47f4651
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-eid-app/package.nix     | 52 ++++++++++++++++++++
 pkgs/tools/security/web-eid-app/default.nix | 53 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 52 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/we/web-eid-app/package.nix
 delete mode 100644 pkgs/tools/security/web-eid-app/default.nix

diff --git a/pkgs/by-name/we/web-eid-app/package.nix b/pkgs/by-name/we/web-eid-app/package.nix
new file mode 100644
index 000000000000..26a7decaa51c
--- /dev/null
+++ b/pkgs/by-name/we/web-eid-app/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+  pcsclite,
+  pkg-config,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "web-eid-app";
+  version = "2.8.0";
+
+  src = fetchFromGitHub {
+    owner = "web-eid";
+    repo = "web-eid-app";
+    rev = "v${version}";
+    hash = "sha256-J0ZUE22zHAYST4GttfBMXQ4ibO7bGuO2ZMBJdO0GsMw=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gtest # required during build of lib/libelectronic-id/lib/libpcsc-cpp
+    pcsclite
+  ];
+
+  meta = {
+    description = "Signing and authentication operations with smart cards for the Web eID browser extension";
+    mainProgram = "web-eid";
+    longDescription = ''
+      The Web eID application performs cryptographic digital signing and
+      authentication operations with electronic ID smart cards for the Web eID
+      browser extension (it is the [native messaging host](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_messaging)
+      for the extension). Also works standalone without the extension in command-line
+      mode.
+    '';
+    homepage = "https://github.com/web-eid/web-eid-app";
+    changelog = "https://github.com/web-eid/web-eid-app/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.flokli ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/web-eid-app/default.nix b/pkgs/tools/security/web-eid-app/default.nix
deleted file mode 100644
index dae430bbadb3..000000000000
--- a/pkgs/tools/security/web-eid-app/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gtest,
-  pcsclite,
-  pkg-config,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "web-eid-app";
-  version = "2.8.0";
-
-  src = fetchFromGitHub {
-    owner = "web-eid";
-    repo = "web-eid-app";
-    rev = "v${version}";
-    hash = "sha256-J0ZUE22zHAYST4GttfBMXQ4ibO7bGuO2ZMBJdO0GsMw=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    gtest # required during build of lib/libelectronic-id/lib/libpcsc-cpp
-    pcsclite
-  ];
-
-  meta = {
-    description = "Signing and authentication operations with smart cards for the Web eID browser extension";
-    mainProgram = "web-eid";
-    longDescription = ''
-      The Web eID application performs cryptographic digital signing and
-      authentication operations with electronic ID smart cards for the Web eID
-      browser extension (it is the [native messaging host](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_messaging)
-      for the extension). Also works standalone without the extension in command-line
-      mode.
-    '';
-    homepage = "https://github.com/web-eid/web-eid-app";
-    changelog = "https://github.com/web-eid/web-eid-app/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.flokli ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7317bc0497d..421c28bb7532 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3696,8 +3696,6 @@ with pkgs;
   # https://github.com/NixOS/nixpkgs/issues/227327
   wafHook = waf.hook;
 
-  web-eid-app = qt6Packages.callPackage ../tools/security/web-eid-app { };
-
   wyrd = callPackage ../tools/misc/wyrd {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
