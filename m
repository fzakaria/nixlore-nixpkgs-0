From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] proot: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 16:11:04 +0000
Message-ID: <472437.patch.6a5365973563@nixpkgs.nixlore.dev>
In-Reply-To: <472437@nixpkgs.nixlore.dev>
References: <472437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472437/commits/6a5365973563b18123901c76ca9126fcfa43b8f7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proot/package.nix b/pkgs/by-name/pr/proot/package.nix
index 02766094fbf8..85f06e549fc8 100644
--- a/pkgs/by-name/pr/proot/package.nix
+++ b/pkgs/by-name/pr/proot/package.nix
@@ -43,10 +43,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  makeFlags = [ "-C src" ];
+  makeFlags = [ "--directory=src" ];
 
   postBuild = ''
-    make -C doc proot/man.1
+    make --directory=doc proot/man.1
   '';
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
