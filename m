From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] hivelytracker: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:34 +0000
Message-ID: <600691.patch.0b0133f6adcc@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/0b0133f6adcc2f364b380beefa0866f30face342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hivelytracker/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hivelytracker/package.nix b/pkgs/by-name/hi/hivelytracker/package.nix
index 0615bf019dda..49ea40ee7d0e 100644
--- a/pkgs/by-name/hi/hivelytracker/package.nix
+++ b/pkgs/by-name/hi/hivelytracker/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "148p320sd8phcpmj4m85ns5zly2dawbp8kgx9ryjfdk24pa88xg6";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
@@ -34,8 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    "-C sdl"
-    "-f Makefile.linux"
+    "-C"
+    "sdl"
+    "-f"
+    "Makefile.linux"
     "PREFIX=$(out)"
   ];
 
