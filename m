From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redocly: add updateScript, add tembleking to maintainers
Date: Mon, 12 Oct 2026 11:39:28 +0000
Message-ID: <573161.patch.f314416b2300@nixpkgs.nixlore.dev>
In-Reply-To: <573161@nixpkgs.nixlore.dev>
References: <573161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573161/commits/f314416b2300f90d939c9283421d5dbd1791ab25
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is a monorepo that also tags other packages, so restrict
nix-update to `@redocly/cli@*` tags. Use the GitHub releases API, as
the Atom feed only returns the 10 most recent releases, which are often
all from other packages in the monorepo.
---
 pkgs/by-name/re/redocly/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 28fa48899ef7..1a537005f28a 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -3,6 +3,7 @@
   nodejs,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
   redocly,
   testers,
 }:
@@ -50,6 +51,13 @@ buildNpmPackage rec {
 
   passthru = {
     tests.version = testers.testVersion { package = redocly; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "@redocly/cli@(.*)"
+        "--use-github-releases"
+      ];
+    };
   };
 
   meta = {
@@ -58,6 +66,9 @@ buildNpmPackage rec {
     homepage = "https://github.com/Redocly/redocly-cli";
     license = lib.licenses.mit;
     mainProgram = "redocly";
-    maintainers = with lib.maintainers; [ szlend ];
+    maintainers = with lib.maintainers; [
+      szlend
+      tembleking
+    ];
   };
 }
