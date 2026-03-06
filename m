From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jchempaint: update mvnHash, disable version updating
Date: Fri, 06 Mar 2026 19:45:26 +0000
Message-ID: <497327.patch.43b026a3b3c6@nixpkgs.nixlore.dev>
In-Reply-To: <497327@nixpkgs.nixlore.dev>
References: <497327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497327/commits/43b026a3b3c65e9d5f00bd6a928e6d9e3c611ffb
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jchempaint/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
index 179f52abcb5b..395c03f863db 100644
--- a/pkgs/by-name/jc/jchempaint/package.nix
+++ b/pkgs/by-name/jc/jchempaint/package.nix
@@ -18,11 +18,11 @@ maven.buildMavenPackage {
   src = fetchFromGitHub {
     owner = "JChemPaint";
     repo = "jchempaint";
-    rev = "de023b6ddc1a13f5af48fa2acc8a2633c36a30fa";
+    rev = "de023b6ddc1a13f5af48fa2acc8a2633c36a30fa"; # this commit was previously a "nightly" release tag
     hash = "sha256-1wcJ1qP8yZg1qe4YkpCRGidHUXc1/1eUabR3NoM6kjc=";
   };
 
-  mvnHash = "sha256-AGDyXyEEDMjPHMlbcxninkciZ7V/ALMUS/OkgBnni18=";
+  mvnHash = "sha256-goISSdlFng1PDrotnZGwLVbXpBB3w1CFYysvLW78bDE=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -71,12 +71,11 @@ maven.buildMavenPackage {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=skip" ]; }; # only update hash
 
   meta = {
     description = "Chemical 2D structure editor application/applet based on the Chemistry Development Kit";
     homepage = "https://jchempaint.github.io";
-    changelog = "https://github.com/JChemPaint/jchempaint/releases/tag/nightly";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ ZZBaron ];
