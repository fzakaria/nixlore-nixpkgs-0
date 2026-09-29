From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: ignore prereleases
Date: Tue, 29 Sep 2026 02:14:48 +0000
Message-ID: <568080.patch.9bf555da7569@nixpkgs.nixlore.dev>
In-Reply-To: <568080@nixpkgs.nixlore.dev>
References: <568080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568080/commits/9bf555da756928bc531a47112df498c263366088
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 1c7ca8cbc9ea..4c91deefc4cd 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -288,7 +288,7 @@ stdenv.mkDerivation (finalAttrs: {
       version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
 
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
 
   meta = {
