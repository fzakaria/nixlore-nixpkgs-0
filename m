From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doxygen: enable strictDeps
Date: Sat, 21 Nov 2026 13:11:55 +0000
Message-ID: <591297.patch.970f2ff7efeb@nixpkgs.nixlore.dev>
In-Reply-To: <591297@nixpkgs.nixlore.dev>
References: <591297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591297/commits/970f2ff7efebfb4c07b2f62d8b46977b74669b23
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index 9ab45d795aa9..7aa13f9ca6d4 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     flex
     bison
+  ]
+  ++ lib.optionals withGui [
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -54,10 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withGui [
     qt6.qtbase
-    qt6.wrapQtAppsHook
     qt6.qtsvg
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-Duse_sys_spdlog=ON"
     "-Duse_sys_fmt=ON"
