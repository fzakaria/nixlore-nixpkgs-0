From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-compose: use finalAttrs pattern instead of rec
Date: Wed, 24 Sep 2025 08:58:08 +0000
Message-ID: <445747.patch.3f5b267352bc@nixpkgs.nixlore.dev>
In-Reply-To: <445747@nixpkgs.nixlore.dev>
References: <445747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445747/commits/3f5b267352bca9ff13a481ba4558bb8444c3046a
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to refer to version

this makes it possible to correctly override version everywhere it is used
---
 pkgs/by-name/pr/process-compose/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
index b943ce3ba632..9e0cf2aeba9c 100644
--- a/pkgs/by-name/pr/process-compose/package.nix
+++ b/pkgs/by-name/pr/process-compose/package.nix
@@ -8,15 +8,16 @@
 let
   config-module = "github.com/f1bonacc1/process-compose/src/config";
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "process-compose";
   version = "1.75.2";
 
   src = fetchFromGitHub {
     owner = "F1bonacc1";
     repo = "process-compose";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BKf8FrgpGhYzuukAFP+OCjvp5bMCQL6BmZ+Tk/E8RIY=";
+
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -36,7 +37,7 @@ buildGoModule rec {
   '';
 
   ldflags = [
-    "-X ${config-module}.Version=v${version}"
+    "-X ${config-module}.Version=v${finalAttrs.version}"
     "-s"
     "-w"
   ];
@@ -61,9 +62,9 @@ buildGoModule rec {
   meta = {
     description = "Simple and flexible scheduler and orchestrator to manage non-containerized applications";
     homepage = "https://github.com/F1bonacc1/process-compose";
-    changelog = "https://github.com/F1bonacc1/process-compose/releases/tag/v${version}";
+    changelog = "https://github.com/F1bonacc1/process-compose/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ thenonameguy ];
     mainProgram = "process-compose";
   };
-}
+})
