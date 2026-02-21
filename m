From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.fast-query-parsers: migrate to finalAttrs
Date: Sat, 21 Feb 2026 13:53:19 +0000
Message-ID: <492778.patch.73639714cc3e@nixpkgs.nixlore.dev>
In-Reply-To: <492778@nixpkgs.nixlore.dev>
References: <492778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492778/commits/73639714cc3eb8fc5177006c38aee5ac2502f56c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fast-query-parsers/default.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fast-query-parsers/default.nix b/pkgs/development/python-modules/fast-query-parsers/default.nix
index 74c5a2b1a610..10bf15c17c79 100644
--- a/pkgs/development/python-modules/fast-query-parsers/default.nix
+++ b/pkgs/development/python-modules/fast-query-parsers/default.nix
@@ -9,7 +9,7 @@
   rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fast-query-parsers";
   version = "1.1.0";
   pyproject = true;
@@ -17,12 +17,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "fast-query-parsers";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gxKySLbBtX/6bXuTtiFw50UhmUwZE8lDaQ5P/g09Qnk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-eMZBKG5j9v3EVVwa7ooZcuIZK5ljeyc+2k1dw3O/TcQ=";
   };
 
@@ -41,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "Ultra-fast query string and url-encoded form-data parsers";
     homepage = "https://github.com/litestar-org/fast-query-parsers";
-    changelog = "https://github.com/litestar-org/fast-query-parsers/releases/tag/${src.tag}";
+    changelog = "https://github.com/litestar-org/fast-query-parsers/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
