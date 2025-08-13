From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lanraragi: use cpanm directly
Date: Wed, 13 Aug 2025 23:28:08 +0000
Message-ID: <433515.patch.024a1d9bd00f@nixpkgs.nixlore.dev>
In-Reply-To: <433515@nixpkgs.nixlore.dev>
References: <433515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433515/commits/024a1d9bd00f74dd7f7bce3253897d5a29d77fcc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lanraragi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lanraragi/package.nix b/pkgs/by-name/la/lanraragi/package.nix
index b80b9aebb6ef..ffd4aeea03ea 100644
--- a/pkgs/by-name/la/lanraragi/package.nix
+++ b/pkgs/by-name/la/lanraragi/package.nix
@@ -30,6 +30,7 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     perl
+    perl.pkgs.Appcpanminus
     makeBinaryWrapper
   ];
 
@@ -74,8 +75,7 @@ buildNpmPackage rec {
     runHook preBuild
 
     # Check if every perl dependency was installed
-    # explicitly call cpanm with perl because the shebang is broken on darwin
-    perl ${perl.pkgs.Appcpanminus}/bin/cpanm --installdeps ./tools --notest
+    cpanm --installdeps ./tools --notest
 
     perl ./tools/install.pl install-full
     rm -r node_modules public/js/vendor/*.map public/css/vendor/*.map
