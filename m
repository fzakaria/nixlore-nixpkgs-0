From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: 1.52.0 -> 1.52.1
Date: Thu, 01 Oct 2026 20:49:44 +0000
Message-ID: <569175.patch.1226ab55c01f@nixpkgs.nixlore.dev>
In-Reply-To: <569175@nixpkgs.nixlore.dev>
References: <569175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569175/commits/1226ab55c01f36d0e1de2061b45ab146ff30e788
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/VictoriaMetrics/VictoriaLogs/releases/tag/v1.52.1
---
 pkgs/by-name/vi/victorialogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 0cf91f12570e..15a2095cc8a3 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "VictoriaLogs";
-  version = "1.52.0";
+  version = "1.52.1";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = lib.recurseIntoAttrs nixosTests.victorialogs;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=v(1\\.52\\.[0-9]+)" ]; };
   };
 
   meta = {
