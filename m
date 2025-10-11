From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: move to by-name, modernize
Date: Sat, 11 Oct 2025 19:29:19 +0000
Message-ID: <451096.patch.d2e658a37c13@nixpkgs.nixlore.dev>
In-Reply-To: <451096@nixpkgs.nixlore.dev>
References: <451096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451096/commits/d2e658a37c13960c15961d5aec85f69b05088939
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockatrice/package.nix | 48 ++++++++++++++++++++++++++
 pkgs/games/cockatrice/default.nix      | 45 ------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 3 files changed, 48 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/co/cockatrice/package.nix
 delete mode 100644 pkgs/games/cockatrice/default.nix

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
new file mode 100644
index 000000000000..2e3647b4b156
--- /dev/null
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  protobuf_21,
+  libsForQt5,
+}:
+
+let
+  protobuf = protobuf_21;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cockatrice";
+  version = "2025-04-03-Release-2.10.2";
+
+  src = fetchFromGitHub {
+    owner = "Cockatrice";
+    repo = "Cockatrice";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-zXAK830SdGT3xN3ST8h9LLy/oWr4MH6TZf57gLfI0e8=";
+  };
+
+  buildInputs = [
+    protobuf
+  ]
+  ++ (with libsForQt5; [
+    qtbase
+    qtmultimedia
+    qttools
+    qtwebsockets
+  ]);
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/Cockatrice/Cockatrice";
+    description = "Cross-platform virtual tabletop for multiplayer card games";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ evanjs ];
+    mainProgram = "cockatrice";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
deleted file mode 100644
index be79a61b87a2..000000000000
--- a/pkgs/games/cockatrice/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkDerivation,
-  cmake,
-  protobuf,
-  qtbase,
-  qtmultimedia,
-  qttools,
-  qtwebsockets,
-  wrapQtAppsHook,
-}:
-
-mkDerivation rec {
-  pname = "cockatrice";
-  version = "2025-04-03-Release-2.10.2";
-
-  src = fetchFromGitHub {
-    owner = "Cockatrice";
-    repo = "Cockatrice";
-    rev = version;
-    sha256 = "sha256-zXAK830SdGT3xN3ST8h9LLy/oWr4MH6TZf57gLfI0e8=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    protobuf
-    qttools
-    qtwebsockets
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  meta = {
-    homepage = "https://github.com/Cockatrice/Cockatrice";
-    description = "Cross-platform virtual tabletop for multiplayer card games";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ evanjs ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..efe308cb6336 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13336,10 +13336,6 @@ with pkgs;
 
   chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
 
-  cockatrice = libsForQt5.callPackage ../games/cockatrice {
-    protobuf = protobuf_21;
-  };
-
   construoBase = lowPrio (
     callPackage ../games/construo {
       libGL = null;
