From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] spicedb: add meta.changelog
Date: Wed, 03 Sep 2025 17:15:52 +0000
Message-ID: <439915.patch.dfbd645ac23d@nixpkgs.nixlore.dev>
In-Reply-To: <439915@nixpkgs.nixlore.dev>
References: <439915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439915/commits/dfbd645ac23df43a2c1449f5707c82d79b4cafcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicedb/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spicedb/package.nix b/pkgs/by-name/sp/spicedb/package.nix
index d7ac54e7cde0..b5d0a70eb1cb 100644
--- a/pkgs/by-name/sp/spicedb/package.nix
+++ b/pkgs/by-name/sp/spicedb/package.nix
@@ -12,14 +12,14 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "authzed";
     repo = "spicedb";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-V+JYWoZclA4agfqXl3oUhxdTlJXeuO3JQIPfqu2idy0=";
   };
 
   vendorHash = "sha256-hr+xIfPjlrH9igRsYeqNOPgx/jWhDfu73gA+/NoWWxI=";
 
   ldflags = [
-    "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'"
+    "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.tag}'"
   ];
 
   subPackages = [ "cmd/spicedb" ];
@@ -34,6 +34,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
+    changelog = "https://github.com/authzed/spicedb/releases/tag/${src.tag}";
     description = "Open source permission database";
     longDescription = ''
       SpiceDB is an open-source permissions database inspired by
