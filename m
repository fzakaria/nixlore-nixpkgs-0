From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nats-py: migrate to finalAttrs
Date: Sat, 13 Jun 2026 12:08:35 +0000
Message-ID: <531343.patch.f1aaf7083327@nixpkgs.nixlore.dev>
In-Reply-To: <531343@nixpkgs.nixlore.dev>
References: <531343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531343/commits/f1aaf7083327a9ec9fe0d2cacd4f8bd66e2a3c12
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-py/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
index 5e5840a067a8..6e4ac3afa1d9 100644
--- a/pkgs/development/python-modules/nats-py/default.nix
+++ b/pkgs/development/python-modules/nats-py/default.nix
@@ -13,7 +13,7 @@
   uvloop,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nats-py";
   version = "2.15.0";
   pyproject = true;
@@ -21,11 +21,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nats.py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rs+C++g21dKZ6c7L5dJYqWSiv4J8qMGobW7R8icUfVw=";
   };
 
-  sourceRoot = "${src.name}/nats";
+  sourceRoot = "${finalAttrs.src.name}/nats";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -73,8 +73,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for NATS.io";
     homepage = "https://github.com/nats-io/nats.py";
-    changelog = "https://github.com/nats-io/nats.py/releases/tag/${src.tag}";
+    changelog = "https://github.com/nats-io/nats.py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
