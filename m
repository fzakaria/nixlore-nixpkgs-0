From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.BioBigFile: move env variable into env for structuredAttrs
Date: Thu, 05 Mar 2026 09:59:28 +0000
Message-ID: <496838.patch.1f93550e0a39@nixpkgs.nixlore.dev>
In-Reply-To: <496838@nixpkgs.nixlore.dev>
References: <496838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496838/commits/1f93550e0a393e25487939e6e8e56da35144c627
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Bio-BigFile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
index 4210ee8f5d3b..8bf33fb12bc5 100644
--- a/pkgs/development/perl-modules/Bio-BigFile/default.nix
+++ b/pkgs/development/perl-modules/Bio-BigFile/default.nix
@@ -24,7 +24,7 @@ buildPerlModule rec {
   # - official documentation: https://www.ensembl.org/info/docs/tools/vep/script/vep_download.html#bigfile
   # - one of the developer's answer: https://github.com/Ensembl/ensembl-vep/issues/1412
   # BioBigfile needs the environment variable KENT_SRC to find kent
-  KENT_SRC = kent.overrideAttrs (old: rec {
+  env.KENT_SRC = kent.overrideAttrs (old: rec {
     pname = "kent";
     version = "335";
 
