From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.twscrape: migrate to finalAttrs
Date: Wed, 27 May 2026 11:12:32 +0000
Message-ID: <524810.patch.96b3f086476c@nixpkgs.nixlore.dev>
In-Reply-To: <524810@nixpkgs.nixlore.dev>
References: <524810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524810/commits/96b3f086476c4ed26646ff7ed947cd27a8f35e9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twscrape/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/twscrape/default.nix b/pkgs/development/python-modules/twscrape/default.nix
index a85ac5d68acd..c0704a289e3d 100644
--- a/pkgs/development/python-modules/twscrape/default.nix
+++ b/pkgs/development/python-modules/twscrape/default.nix
@@ -14,7 +14,7 @@
   pytest-httpx,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "twscrape";
   version = "0.18.1";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "twscrape";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FQYBC/b2L+c6UtqMZcsuVom01n0sRpBvMTnE2zZh86U=";
   };
 
@@ -50,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Twitter API scrapper with authorization support";
     homepage = "https://github.com/vladkens/twscrape";
-    changelog = "https://github.com/vladkens/twscrape/releases/tag/v${version}";
+    changelog = "https://github.com/vladkens/twscrape/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.amadejkastelic ];
   };
-}
+})
