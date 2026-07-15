From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] expect: switch to tcl8Packages.expect_5
Date: Wed, 15 Jul 2026 11:27:05 +0000
Message-ID: <542204.patch.a7a065714456@nixpkgs.nixlore.dev>
In-Reply-To: <542204@nixpkgs.nixlore.dev>
References: <542204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542204/commits/a7a065714456bf8c74172020b6985fce412b566b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tclPackages.expect will be bumped to 6.0a1, because expect 5.x is not
compatible with Tcl 9, which we want to make the default because Tcl 8
is EoL.

However, we don't want to switch the top-level expect package (which is
very deep in the dependency tree) to an alpha, so while we wait for a
regular 6.0 release we will keep it on 5.x.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06ef7f62abba..51b2fe403f6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2003,7 +2003,7 @@ with pkgs;
 
   exiftool = perlPackages.ImageExifTool;
 
-  expect = tclPackages.expect;
+  expect = tcl8Packages.expect_5;
 
   Fabric = with python3Packages; toPythonApplication fabric;
 
