From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aggregateModules: Stop sourcing ${stdenvNoCC}/setup
Date: Mon, 26 Oct 2026 20:54:58 +0000
Message-ID: <579390.patch.130bbf31e442@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390/commits/130bbf31e44289d844852f0b318b4c33e1a1e962
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aggregateModules was changed to use buildEnv instead of mkDerivation in
2009 in 089eef511c7e865867d6abf7a22bc2df8cacbf99 ("* Module aggregator:
use buildEnv, which is much faster because it"). A line was added to
source ${stdenv}/setup as buildEnv was implemented with a different
builder than mkDerivation which didn't do it.

Since then, buildEnv has been reimplemented on top of the stdenv builder
so that line can be removed.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index c32e4177e581..162e39d27ecc 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -1,5 +1,4 @@
 {
-  stdenvNoCC,
   kmod,
   modules,
   buildEnv,
@@ -17,8 +16,6 @@ buildEnv {
   ];
 
   postBuild = ''
-    source ${stdenvNoCC}/setup
-
     if ! test -d "$out/lib/modules"; then
       echo "No modules found."
       # To support a kernel without modules
