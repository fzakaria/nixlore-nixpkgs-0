From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llama-parse: migrate to finalAttrs
Date: Sat, 07 Mar 2026 14:24:43 +0000
Message-ID: <497583.patch.a334e2849283@nixpkgs.nixlore.dev>
In-Reply-To: <497583@nixpkgs.nixlore.dev>
References: <497583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497583/commits/a334e2849283b34e1ab89e865972d420d176a9b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-parse/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-parse/default.nix b/pkgs/development/python-modules/llama-parse/default.nix
index 670b479069f2..88b6636c6c3c 100644
--- a/pkgs/development/python-modules/llama-parse/default.nix
+++ b/pkgs/development/python-modules/llama-parse/default.nix
@@ -6,14 +6,14 @@
   hatchling,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llama-parse";
   version = "0.6.94";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_parse";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-2eQ0fsbKoenVJmzF1NiymimqDQlI2SGibHPT5Kr1unI=";
   };
 
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
