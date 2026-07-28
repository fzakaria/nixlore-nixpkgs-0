From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-check: 4.3.1 -> 4.7.4
Date: Tue, 28 Jul 2026 18:42:19 +0000
Message-ID: <546785.patch.071ecc6285f6@nixpkgs.nixlore.dev>
In-Reply-To: <546785@nixpkgs.nixlore.dev>
References: <546785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546785/commits/071ecc6285f61f7329d82844a710c43905155808
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed the tags from svelte-check-X.Y.Z to svelte-check@X.Y.Z
starting with 4.3.2, which stalled the update script.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sv/svelte-check/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index c2db29dcf953..e7f8db77482c 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-check";
-  version = "4.3.1";
+  version = "4.7.4";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
-    tag = "svelte-check-${finalAttrs.version}";
-    hash = "sha256-+KDl7tTyXo6QMQpMGA4hSChDaPrfqfVKJXGunTlo9Rg=";
+    tag = "svelte-check@${finalAttrs.version}";
+    hash = "sha256-fjJp+4XAwUPZV8kVvgHnb1LVJbamzrboS3Taax1Vwvs=";
   };
 
   pnpmWorkspaces = [ "svelte-check..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-43AIkVzpcq/Y+QO2k7pkr6CN340idXJEpie0gVdxra8=";
+    hash = "sha256-lzphyVC1fpT5EFIuVz7ZMAiSLeyXhjSuOpAqSklh6QU=";
   };
 
   nativeBuildInputs = [
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     extraArgs = [
       "--use-github-releases"
       "--version-regex"
-      "svelte-check-(.*)"
+      "svelte-check@(.*)"
     ];
   };
 
