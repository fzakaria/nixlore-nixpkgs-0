From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] audiobookshelf: fix ignored --only-production flag
Date: Sun, 18 Oct 2026 23:16:38 +0000
Message-ID: <575784.patch.bbd4538e494b@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/bbd4538e494b754c65e9da277c9e872579e58da2
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 056be15f745c..9f8f3716d836 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -46,7 +46,7 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [ python3 ];
 
   dontNpmBuild = true;
-  npmInstallFlags = [ "--only-production" ];
+  npmInstallFlags = [ "--omit=dev" ];
 
   client = callPackage ./client.nix { inherit (finalAttrs) src version nodejs; };
 
