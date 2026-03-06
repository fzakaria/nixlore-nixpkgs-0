From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llama-index-cli: migrate to finalAttrs
Date: Fri, 06 Mar 2026 08:13:20 +0000
Message-ID: <497127.patch.b5573d7f07a1@nixpkgs.nixlore.dev>
In-Reply-To: <497127@nixpkgs.nixlore.dev>
References: <497127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497127/commits/b5573d7f07a11d219c5aa2fb1583a359a25e6253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-cli/default.nix b/pkgs/development/python-modules/llama-index-cli/default.nix
index 8b1b6a184118..527883d53771 100644
--- a/pkgs/development/python-modules/llama-index-cli/default.nix
+++ b/pkgs/development/python-modules/llama-index-cli/default.nix
@@ -9,14 +9,14 @@
   llama-index-vector-stores-chroma,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llama-index-cli";
   version = "0.5.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_cli";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-ot5aIvZ19gkIyM0f2HPxMs8r/fNGL6ee9fvmuVcnows=";
   };
 
@@ -40,4 +40,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
