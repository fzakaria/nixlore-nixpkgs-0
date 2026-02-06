From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/68] git-upstream: refactor
Date: Fri, 06 Feb 2026 21:29:53 +0000
Message-ID: <487760.patch.1cf973f1c308@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/1cf973f1c3083b549c0cf94ee07dcce12b2cb1eb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gi/git-upstream/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-upstream/package.nix b/pkgs/by-name/gi/git-upstream/package.nix
index 640cd2d8b822..b63abd7f7981 100644
--- a/pkgs/by-name/gi/git-upstream/package.nix
+++ b/pkgs/by-name/gi/git-upstream/package.nix
@@ -4,17 +4,15 @@
   rustPlatform,
   nix-update-script,
 }:
-let
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-upstream";
   version = "1.6.0";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "9999years";
     repo = "git-upstream";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rdxpo1OZD/fpBm76zD7U/YeZOBpliKXJN87LJkw6A28=";
   };
 
@@ -22,7 +20,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     homepage = "https://github.com/9999years/git-upstream";
-    changelog = "https://github.com/9999years/git-upstream/releases/tag/v${version}";
+    changelog = "https://github.com/9999years/git-upstream/releases/tag/v${finalAttrs.version}";
     description = "Shortcut for `git push --set-upstream`";
     license = [ lib.licenses.mit ];
     maintainers = [ lib.maintainers._9999years ];
@@ -30,4 +28,4 @@ rustPlatform.buildRustPackage {
   };
 
   passthru.updateScript = nix-update-script { };
-}
+})
