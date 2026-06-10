From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix tpython3Packages.dvclive: migrate to finalAttrs
Date: Wed, 10 Jun 2026 18:41:22 +0000
Message-ID: <530467.patch.940db1428f57@nixpkgs.nixlore.dev>
In-Reply-To: <530467@nixpkgs.nixlore.dev>
References: <530467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530467/commits/940db1428f575982a76aa50948de4f640826e349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvclive/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
index 1e8e9c89f332..e22e127af962 100644
--- a/pkgs/development/python-modules/dvclive/default.nix
+++ b/pkgs/development/python-modules/dvclive/default.nix
@@ -39,7 +39,7 @@
   fastai,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvclive";
   version = "3.49.1";
   pyproject = true;
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvclive";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-dB8V0CYVw8qN67Lykc9vaSWyCEDO7dROX6JrxO1WBv0=";
   };
 
@@ -123,8 +123,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for logging machine learning metrics and other metadata in simple file formats";
     homepage = "https://github.com/iterative/dvclive";
-    changelog = "https://github.com/iterative/dvclive/releases/tag/${src.tag}";
+    changelog = "https://github.com/iterative/dvclive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
