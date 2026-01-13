From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flood-for-transmission: set passthru.updateScript
Date: Tue, 13 Jan 2026 04:27:12 +0000
Message-ID: <479566.patch.e279fa448088@nixpkgs.nixlore.dev>
In-Reply-To: <479566@nixpkgs.nixlore.dev>
References: <479566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479566/commits/e279fa448088689d6807e572c762723e243e3377
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index 0f9001f2cc45..9f92ac7b247b 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -3,6 +3,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -28,6 +29,8 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Flood clone for Transmission";
     homepage = "https://github.com/johman10/flood-for-transmission";
