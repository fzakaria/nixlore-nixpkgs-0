From: "David Isaksson" <davidisaksson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globulation2: set pname and version
Date: Wed, 01 Apr 2026 15:46:41 +0000
Message-ID: <505724.patch.4d430efa0402@nixpkgs.nixlore.dev>
In-Reply-To: <505724@nixpkgs.nixlore.dev>
References: <505724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505724/commits/4d430efa040288c759c280e65d8e5481838bf697
X-GitHub-Login: Granddave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globulation2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/globulation2/package.nix b/pkgs/by-name/gl/globulation2/package.nix
index b1a210712b32..7f65fdc79a5b 100644
--- a/pkgs/by-name/gl/globulation2/package.nix
+++ b/pkgs/by-name/gl/globulation2/package.nix
@@ -19,7 +19,6 @@
   fetchpatch,
 }:
 let
-  version = "0.9.4";
   patchlevel = "4";
   tutorial4patch = fetchurl {
     url = "http://bugs.debian.org/cgi-bin/bugreport.cgi?msg=34;filename=tutorial-part4.map.bspatch;att=1;bug=595448";
@@ -28,10 +27,11 @@ let
   };
 in
 stdenv.mkDerivation rec {
-  name = "glob2-${version}.${patchlevel}";
+  pname = "glob2";
+  version = "0.9.4.${patchlevel}";
 
   src = fetchurl {
-    url = "mirror://savannah/glob2/${version}/${name}.tar.gz";
+    url = "mirror://savannah/glob2/${version}/${pname}-${version}.tar.gz";
     sha256 = "1f0l2cqp2g3llhr9jl6jj15k0wb5q8n29vqj99xy4p5hqs78jk8g";
   };
 
