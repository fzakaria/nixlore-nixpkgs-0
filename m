From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] flatpak: ignore prereleases
Date: Tue, 29 Sep 2026 10:43:53 +0000
Message-ID: <568216.patch.76880c788ac7@nixpkgs.nixlore.dev>
In-Reply-To: <568216@nixpkgs.nixlore.dev>
References: <568216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568216/commits/76880c788ac7db0ec3640da9869f34f7bc8165e9
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bf555da756928bc531a47112df498c263366088)
---
 pkgs/by-name/fl/flatpak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index eed614296c52..2f9cedf01c55 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -288,7 +288,7 @@ stdenv.mkDerivation (finalAttrs: {
       version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
 
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
 
   meta = {
