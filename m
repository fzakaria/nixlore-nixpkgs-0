From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tiered-debug: migrate to finalAttrs
Date: Wed, 05 Aug 2026 22:02:59 +0000
Message-ID: <549687.patch.cca753ed369e@nixpkgs.nixlore.dev>
In-Reply-To: <549687@nixpkgs.nixlore.dev>
References: <549687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549687/commits/cca753ed369ea66fc60805ec549c41bddbd6d1b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tiered-debug/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
index 84554ab49520..75937691c058 100644
--- a/pkgs/development/python-modules/tiered-debug/default.nix
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -7,7 +7,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tiered-debug";
   version = "1.5.1";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "untergeek";
     repo = "tiered-debug";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PIqRReT+m5nlq9koD88XJMeUvUsRwrXCqZDTylZGgPg=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python logging helper module that allows for multiple tiers of debug logging";
     homepage = "https://github.com/untergeek/tiered-debug";
-    changelog = "https://github.com/untergeek/tiered-debug/releases/tag/${src.tag}";
+    changelog = "https://github.com/untergeek/tiered-debug/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
