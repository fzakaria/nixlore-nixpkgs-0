From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] frotz: modernize
Date: Fri, 21 Nov 2025 19:42:33 +0000
Message-ID: <463841.patch.c67e16d85941@nixpkgs.nixlore.dev>
In-Reply-To: <463841@nixpkgs.nixlore.dev>
References: <463841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463841/commits/c67e16d85941294daaf71328d6c789f841ebcfc7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/fr/frotz/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frotz/package.nix b/pkgs/by-name/fr/frotz/package.nix
index cf86692cd893..1a51639015aa 100644
--- a/pkgs/by-name/fr/frotz/package.nix
+++ b/pkgs/by-name/fr/frotz/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.com";
     owner = "DavidGriffith";
     repo = "frotz";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-XZjimskjupTtYdgfVaOS2QnQrDIBSwkJqxrffdjgZk0=";
   };
 
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  enableParallelBuilding = true;
   nativeBuildInputs = [
     which
     pkg-config
