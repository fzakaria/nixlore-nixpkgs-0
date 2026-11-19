From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] php.extensions.decimer: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:28 +0000
Message-ID: <590531.patch.6553f802bfff@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/6553f802bfff9f70b6944964dc6527d5bd5c5bf4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/excimer/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/excimer/default.nix b/pkgs/development/php-packages/excimer/default.nix
index d22032f698e2..57f0a16bba4b 100644
--- a/pkgs/development/php-packages/excimer/default.nix
+++ b/pkgs/development/php-packages/excimer/default.nix
@@ -5,26 +5,23 @@
   fetchFromGitHub,
 }:
 
-let
+buildPecl (finalAttrs: {
   version = "1.2.6";
-in
-buildPecl {
-  inherit version;
   pname = "excimer";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-excimer";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-LnmhItq7OpxXXE6EnTOXZVdfo+MTa2Ud9j16rs8dTBo=";
   };
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://pecl.php.net/package-changelog.php?package=excimer&release=${version}";
+    changelog = "https://pecl.php.net/package-changelog.php?package=excimer&release=${finalAttrs.version}";
     description = "PHP extension that provides an interrupting timer and a low-overhead sampling profiler";
     license = lib.licenses.asl20;
     homepage = "https://mediawiki.org/wiki/Excimer";
     teams = [ lib.teams.php ];
   };
-}
+})
