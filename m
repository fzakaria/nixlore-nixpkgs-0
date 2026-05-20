From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.multiregex: migrate to finalAttrs
Date: Wed, 20 May 2026 18:01:19 +0000
Message-ID: <522318.patch.376c7454173b@nixpkgs.nixlore.dev>
In-Reply-To: <522318@nixpkgs.nixlore.dev>
References: <522318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522318/commits/376c7454173b73d4dc876e9e6981a7958e36f386
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multiregex/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/multiregex/default.nix b/pkgs/development/python-modules/multiregex/default.nix
index 33e1ecdeebd9..994d7c401fb3 100644
--- a/pkgs/development/python-modules/multiregex/default.nix
+++ b/pkgs/development/python-modules/multiregex/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "multiregex";
   version = "2.0.4";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "quantco";
     repo = "multiregex";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BWADzarhnzcz2ZvD33XcQpQIIJ0hmhUT33HyUbB1wH0=";
   };
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Quickly match many regexes against a string";
     homepage = "https://github.com/quantco/multiregex";
-    changelog = "https://github.com/quantco/multiregex/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/quantco/multiregex/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
