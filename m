From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weasyprint: fix darwin build
Date: Sun, 03 Aug 2025 21:38:17 +0000
Message-ID: <430766.patch.5f5ab96aa65b@nixpkgs.nixlore.dev>
In-Reply-To: <430766@nixpkgs.nixlore.dev>
References: <430766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430766/commits/5f5ab96aa65be84bc84cf1e82b7edf52196a1025
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests rely on local darwin networking, enable.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/weasyprint/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index fce0a2c3baca..84f96cdfc1e7 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
   version = "65.1";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "WeasyPrint";
@@ -112,10 +114,5 @@ buildPythonPackage rec {
     homepage = "https://weasyprint.org/";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.apm ];
-    badPlatforms = [
-      # Fatal Python error: Segmentation fault
-      # "...weasyprint/pdf/fonts.py", line 221 in _harfbuzz_subset
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
