From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellystat: add passthru.tests
Date: Sat, 15 Aug 2026 10:44:09 +0000
Message-ID: <552946.patch.30113ad5b97e@nixpkgs.nixlore.dev>
In-Reply-To: <552946@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946/commits/30113ad5b97e7a59e0649b4ec9fd273936238c6e
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellystat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jellystat/package.nix b/pkgs/by-name/je/jellystat/package.nix
index 1f8057856e8e..cc337c236a6d 100644
--- a/pkgs/by-name/je/jellystat/package.nix
+++ b/pkgs/by-name/je/jellystat/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nodejs_22,
   nix-update-script,
+  nixosTests,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "jellystat";
@@ -58,6 +59,7 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) jellystat; };
   };
 
   meta = with lib; {
