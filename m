From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] surge: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:17:42 +0000
Message-ID: <600695.patch.32a5fb4d1dae@nixpkgs.nixlore.dev>
In-Reply-To: <600695@nixpkgs.nixlore.dev>
References: <600695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600695/commits/32a5fb4d1dae3ad562c63ca7838e4ee6ec18bde3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index d8f039bf1e12..b5f360ee5cf0 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -50,11 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gitMinimal
     pkg-config
     python3
+    rsync
   ];
 
   buildInputs = [
@@ -67,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     zenity
     curl
-    rsync
   ];
 
   # Fix build with gcc 15
