From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] hunspellDicts: Fix splicting of python3.withPackages for cross
Date: Mon, 20 Oct 2025 18:38:55 +0000
Message-ID: <453947.patch.08dd5cbeb6fb@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/08dd5cbeb6fb1280d4d0ae5ab7303e351457aa52
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 06858494a28f..b7a0b8ff9ad5 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -3,6 +3,7 @@
 {
   lib,
   stdenvNoCC,
+  pkgsBuildBuild,
   fetchurl,
   fetchzip,
   fetchFromGitHub,
@@ -1323,7 +1324,7 @@ rec {
     dictFileName = "ko_KR";
     readmeFile = "README.md";
 
-    nativeBuildInputs = [ (python3.withPackages (ps: [ ps.pyyaml ])) ];
+    nativeBuildInputs = [ (pkgsBuildBuild.python3.withPackages (ps: [ ps.pyyaml ])) ];
 
     preInstall = ''
       mv ko.aff ko_KR.aff
