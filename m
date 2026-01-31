From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdirstat: 1.9 -> 2.0
Date: Sat, 31 Jan 2026 02:18:53 +0000
Message-ID: <485528.patch.7b657646e0a3@nixpkgs.nixlore.dev>
In-Reply-To: <485528@nixpkgs.nixlore.dev>
References: <485528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485528/commits/7b657646e0a309bba9fb67f3a049f722ed5a3c34
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdirstat/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qd/qdirstat/package.nix b/pkgs/by-name/qd/qdirstat/package.nix
index b57191d3321b..2649b7b26ccc 100644
--- a/pkgs/by-name/qd/qdirstat/package.nix
+++ b/pkgs/by-name/qd/qdirstat/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  libsForQt5,
+  qt6Packages,
   coreutils,
   xdg-utils,
   bash,
@@ -13,20 +13,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdirstat";
-  version = "1.9";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "shundhammer";
     repo = "qdirstat";
     rev = finalAttrs.version;
-    hash = "sha256-pwdmltHDNwUMx1FNOoiXl5Pna0zlKqahmicBCN6UVSU=";
+    hash = "sha256-qkXu3W6umAlSVlTXaQT/UmC3gzVt6BVy4EZzLBYI94s=";
   };
 
   nativeBuildInputs = [
     makeWrapper
   ]
-  ++ (with libsForQt5; [
+  ++ (with qt6Packages; [
     qmake
+    qt5compat
     wrapQtAppsHook
   ]);
 
