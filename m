From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ua-parser-rs: modernize
Date: Sun, 30 Aug 2026 08:31:56 +0000
Message-ID: <557930.patch.6f135b1d924b@nixpkgs.nixlore.dev>
In-Reply-To: <557930@nixpkgs.nixlore.dev>
References: <557930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557930/commits/6f135b1d924b95687fd68086737d494f827750d1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ua-parser-rs/default.nix          | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ua-parser-rs/default.nix b/pkgs/development/python-modules/ua-parser-rs/default.nix
index c344f76ea276..d112285f78dd 100644
--- a/pkgs/development/python-modules/ua-parser-rs/default.nix
+++ b/pkgs/development/python-modules/ua-parser-rs/default.nix
@@ -8,21 +8,23 @@
   rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ua-parser-rs";
   version = "0.1.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ua-parser";
     repo = "uap-rust";
-    tag = "ua-parser-rs-${version}";
+    tag = "ua-parser-rs-${finalAttrs.version}";
     hash = "sha256-8IU4NNW0v2zl6COtL6o7FALxqYNVKBGhERugxpXIN5g=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-PNkyd9/0DdIqEmXbnw3dZs5ajWSo0rLhjJwRu3H06Cc=";
   };
 
@@ -40,10 +42,12 @@ buildPythonPackage rec {
 
   passthru.updateScript = gitUpdater { rev-prefix = "ua-parser-rs-"; };
 
+  pythonImportsCheck = [ "ua_parser_rs" ];
+
   meta = {
     description = "Native accelerator for ua-parser";
     homepage = "https://github.com/ua-parser/uap-rust/tree/main/ua-parser-py";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
