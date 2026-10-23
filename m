From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hsluv: migrate to finalAttrs
Date: Fri, 23 Oct 2026 20:30:14 +0000
Message-ID: <578037.patch.b08407b84b1d@nixpkgs.nixlore.dev>
In-Reply-To: <578037@nixpkgs.nixlore.dev>
References: <578037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578037/commits/b08407b84b1db301178968972ccd1e46bb4c82de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hsluv/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hsluv/default.nix b/pkgs/development/python-modules/hsluv/default.nix
index 2819701da171..f481fb476da0 100644
--- a/pkgs/development/python-modules/hsluv/default.nix
+++ b/pkgs/development/python-modules/hsluv/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hsluv";
   version = "5.0.5";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hsluv";
     repo = "hsluv-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-M2oELRuDwsFgmywtTLiTaL86ANh4gn9W7hwjDlgiMRo=";
   };
 
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of HSLuv";
     homepage = "https://github.com/hsluv/hsluv-python";
-    changelog = "https://github.com/hsluv/hsluv-python/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/hsluv/hsluv-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
