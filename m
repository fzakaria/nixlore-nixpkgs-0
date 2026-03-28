From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.withings-sync: migrate to finalAttrs
Date: Sat, 28 Mar 2026 17:47:19 +0000
Message-ID: <504432.patch.7f106c61e068@nixpkgs.nixlore.dev>
In-Reply-To: <504432@nixpkgs.nixlore.dev>
References: <504432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504432/commits/7f106c61e06817eec7a51084f5a998de027910e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/withings-sync/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 90a3657447ee..9a55b19272d7 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -10,7 +10,7 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "withings-sync";
   version = "5.3.2";
   pyproject = true;
@@ -18,13 +18,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jaroslawhartman";
     repo = "withings-sync";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1pDM5paSXPQCOG5LRFxnp19K1iHcsfrGC9e7SEyxUDs=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "1.0.0.dev1" "${version}"
+      --replace-fail "1.0.0.dev1" "${finalAttrs.version}"
   '';
 
   build-system = [ poetry-core ];
@@ -42,9 +42,9 @@ buildPythonPackage rec {
   meta = {
     description = "Synchronisation of Withings weight";
     homepage = "https://github.com/jaroslawhartman/withings-sync";
-    changelog = "https://github.com/jaroslawhartman/withings-sync/releases/tag/${src.tag}";
+    changelog = "https://github.com/jaroslawhartman/withings-sync/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "withings-sync";
   };
-}
+})
