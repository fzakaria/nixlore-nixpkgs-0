From: "levonk" <277861+levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrig: use nodejs_24
Date: Tue, 17 Nov 2026 15:20:36 +0000
Message-ID: <589554.patch.efcf7ce2b3dd@nixpkgs.nixlore.dev>
In-Reply-To: <589554@nixpkgs.nixlore.dev>
References: <589554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589554/commits/efcf7ce2b3ddb4a30c73c044af8267d5b57c6186
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable __structuredAttrs.

Assisted-by: Devin (SWE-2 Flash Medium)
---
 pkgs/by-name/op/openrig/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrig/package.nix b/pkgs/by-name/op/openrig/package.nix
index 2f812ec82114..574062789889 100644
--- a/pkgs/by-name/op/openrig/package.nix
+++ b/pkgs/by-name/op/openrig/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
   fetchzip,
   nix-update-script,
-  nodejs_22,
+  nodejs_24,
   openssh,
   rsync,
   tmux,
@@ -16,10 +16,12 @@
 }:
 
 buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "openrig";
   version = "0.7.16";
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@openrig/cli/-/cli-${finalAttrs.version}.tgz";
@@ -41,7 +43,7 @@ buildNpmPackage (finalAttrs: {
     ":"
     (lib.makeBinPath (
       [
-        nodejs_22
+        nodejs_24
         tmux
         rsync
         git
