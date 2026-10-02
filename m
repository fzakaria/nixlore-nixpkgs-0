From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] blender: fix pname when using withPackages
Date: Fri, 02 Oct 2026 11:33:27 +0000
Message-ID: <569413.patch.4e4c685252d0@nixpkgs.nixlore.dev>
In-Reply-To: <569413@nixpkgs.nixlore.dev>
References: <569413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569413/commits/4e4c685252d013635a29f3c34fe5ea31ab334b18
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
index a3700fa9f12d..5bb7aff7f6f9 100644
--- a/pkgs/by-name/bl/blender/wrapper.nix
+++ b/pkgs/by-name/bl/blender/wrapper.nix
@@ -5,7 +5,7 @@
   extraModules ? [ ],
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = blender.pname + "-wrapped";
+  pname = blender.pname;
   src = blender;
 
   inherit (blender) version meta;
