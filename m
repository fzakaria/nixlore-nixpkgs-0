From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.playwright-stealth: migrate to finalAttrs
Date: Wed, 21 Jan 2026 10:09:07 +0000
Message-ID: <482228.patch.8b60a864fe47@nixpkgs.nixlore.dev>
In-Reply-To: <482228@nixpkgs.nixlore.dev>
References: <482228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482228/commits/8b60a864fe475d725c09129f476374a849e217e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/playwright-stealth/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/playwright-stealth/default.nix b/pkgs/development/python-modules/playwright-stealth/default.nix
index f8202b840722..e6b716e9b2e2 100644
--- a/pkgs/development/python-modules/playwright-stealth/default.nix
+++ b/pkgs/development/python-modules/playwright-stealth/default.nix
@@ -6,14 +6,14 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "playwright-stealth";
   version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "playwright_stealth";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-o29zXWFGnBK9oXm1jV/EIou+5hyc9bE0OxSXpf1R7Bo=";
   };
 
@@ -29,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
