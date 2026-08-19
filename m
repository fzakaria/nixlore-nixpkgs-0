From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.liccheck: migrate to finalAttrs
Date: Wed, 19 Aug 2026 10:14:53 +0000
Message-ID: <554240.patch.fc0ac18effce@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/fc0ac18effce06d0ef1c0a6331f62afa515c968f
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liccheck/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/liccheck/default.nix b/pkgs/development/python-modules/liccheck/default.nix
index fdf025b3038f..54e23a9a22d0 100644
--- a/pkgs/development/python-modules/liccheck/default.nix
+++ b/pkgs/development/python-modules/liccheck/default.nix
@@ -13,7 +13,7 @@
   toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "liccheck";
   version = "0.9.3";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dhatim";
     repo = "python-license-check";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ohq3ZsbZcyqhwmvaVF/+mo7lNde5gjbz8pwhzHi3SPY=";
   };
 
@@ -46,9 +46,9 @@ buildPythonPackage rec {
   meta = {
     description = "Check python packages from requirement.txt and report issues";
     homepage = "https://github.com/dhatim/python-license-check";
-    changelog = "https://github.com/dhatim/python-license-check/releases/tag/${src.tag}";
+    changelog = "https://github.com/dhatim/python-license-check/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "liccheck";
   };
-}
+})
