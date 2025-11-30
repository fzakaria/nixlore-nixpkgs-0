From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adwaita-qt: refactor derivation to use finalAttrs and update fetchFromGitHub args
Date: Sun, 30 Nov 2025 14:37:53 +0000
Message-ID: <466580.patch.1867599dc4d1@nixpkgs.nixlore.dev>
In-Reply-To: <466580@nixpkgs.nixlore.dev>
References: <466580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466580/commits/1867599dc4d142be6e4b291384179be2d73a13cd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to `stdenv.mkDerivation (finalAttrs: { ... })` for consistency
- Replace `rev`/`sha256` with `tag`/`hash` in `fetchFromGitHub`
- Qualify `license` and `platforms` with `lib.` instead of relying on `with lib`
---
 pkgs/by-name/ad/adwaita-qt/package.nix | 32 +++++++++++++-------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ad/adwaita-qt/package.nix b/pkgs/by-name/ad/adwaita-qt/package.nix
index bfa229339440..ed0de122961d 100644
--- a/pkgs/by-name/ad/adwaita-qt/package.nix
+++ b/pkgs/by-name/ad/adwaita-qt/package.nix
@@ -11,7 +11,7 @@
   useQt6 ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adwaita-qt";
   version = "1.4.2";
 
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "FedoraQt";
     repo = "adwaita-qt";
-    rev = version;
-    sha256 = "sha256-K/+SL52C+M2OC4NL+mhBnm/9BwH0KNNTGIDmPwuUwkM=";
+    tag = finalAttrs.version;
+    hash = "sha256-K/+SL52C+M2OC4NL+mhBnm/9BwH0KNNTGIDmPwuUwkM=";
   };
 
   nativeBuildInputs = [
@@ -32,18 +32,18 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
-  buildInputs = [
-    qt5.qtbase
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libxcb
-  ]
-  ++ lib.optionals (!useQt6) [
-    qt5.qtx11extras
-  ]
-  ++ lib.optionals useQt6 [
-    qt6.qtwayland
-  ];
+  buildInputs =
+    lib.optionals (!useQt6) [
+      qt5.qtbase
+      qt5.qtx11extras
+    ]
+    ++ lib.optionals useQt6 [
+      qt6.qtbase
+      qt6.qtwayland
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libxcb
+    ];
 
   # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
   dontWrapQtApps = true;
@@ -69,4 +69,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
