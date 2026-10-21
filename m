From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: mark with knownVulnerabilities CVE-2026-109618, CVE-2026-109619
Date: Wed, 21 Oct 2026 04:35:05 +0000
Message-ID: <576680.patch.03cd045cfcbe@nixpkgs.nixlore.dev>
In-Reply-To: <576680@nixpkgs.nixlore.dev>
References: <576680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576680/commits/03cd045cfcbeac98c37c06c557e01b8c56896d2e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are critical remote code execution bugs. Patch is due tomorrow, so
mark php as vulnerable now to ensure users update immediately.
---
 pkgs/development/interpreters/php/generic.nix | 4 ++++
 pkgs/top-level/php-packages.nix               | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index a1dcce92de39..0ac5b3438f78 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -431,6 +431,10 @@ let
             license = lib.licenses.php301;
             mainProgram = "php";
             teams = [ lib.teams.php ];
+            knownVulnerabilities = [
+              "CVE-2026-109618"
+              "CVE-2026-109619"
+            ];
             platforms = lib.platforms.all;
             outputsToInstall = [
               "out"
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index cd96feeb3c01..02e0a8dd6103 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -208,6 +208,7 @@ lib.makeScope pkgs.newScope (
               homepage
               license
               platforms
+              knownVulnerabilities
               ;
           }
           // args.meta or { };
