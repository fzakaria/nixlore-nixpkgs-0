From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] python313Packages.swh-shard: switch to `finalAttrs` pattern
Date: Mon, 16 Mar 2026 07:08:34 +0000
Message-ID: <500321.patch.d22dafbedd5c@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/d22dafbedd5c5053dd0887f327c0687964514f8f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-shard/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/swh-shard/default.nix b/pkgs/development/python-modules/swh-shard/default.nix
index 37e67ce539c9..77081e120d08 100644
--- a/pkgs/development/python-modules/swh-shard/default.nix
+++ b/pkgs/development/python-modules/swh-shard/default.nix
@@ -15,7 +15,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "swh-shard";
   version = "2.2.0";
   pyproject = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     group = "swh";
     owner = "devel";
     repo = "swh-shard";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-97oZ+Wa8GmyL2V4CnlSvaTbQZJ+mPbg6uVmWd0oxv1Q=";
   };
 
@@ -66,7 +66,7 @@ buildPythonPackage rec {
   disabledTests = [
     "test_setup_log_handler_with_env_configuration"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # assert (51675136 - 51396608) < (100 * 1024)
     "test_memleak"
     # ValueError: Cannot convert negative int
@@ -76,10 +76,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-shard/-/tags/v2.2.0";
+    changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-shard/-/tags/${finalAttrs.src.tag}";
     description = "Shard File Format for the Software Heritage Object Storage";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-shard";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
