From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llama-index-readers-docling: migrate to finalAttrs
Date: Fri, 04 Sep 2026 08:46:30 +0000
Message-ID: <559804.patch.eebfee2201f3@nixpkgs.nixlore.dev>
In-Reply-To: <559804@nixpkgs.nixlore.dev>
References: <559804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559804/commits/eebfee2201f3797f77ea372a57524ef81796fc7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-docling/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-docling/default.nix b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
index bc215dd09331..46828de68d08 100644
--- a/pkgs/development/python-modules/llama-index-readers-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
@@ -9,14 +9,14 @@
   numpy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llama-index-readers-docling";
   version = "0.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_docling";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-Dlk1ccFQGdvTYWeu6Lhr+vpPHHSHGosTOeW3NF9CQ7o=";
   };
 
@@ -40,4 +40,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
