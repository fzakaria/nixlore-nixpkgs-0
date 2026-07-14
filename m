From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uuid-utils: modernize
Date: Tue, 14 Jul 2026 16:26:52 +0000
Message-ID: <541859.patch.63b118e32702@nixpkgs.nixlore.dev>
In-Reply-To: <541859@nixpkgs.nixlore.dev>
References: <541859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541859/commits/63b118e3270208700dca8676216302fd40006793
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/uuid-utils/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
index 0e76ff406aa3..aebb314238c7 100644
--- a/pkgs/development/python-modules/uuid-utils/default.nix
+++ b/pkgs/development/python-modules/uuid-utils/default.nix
@@ -7,20 +7,21 @@
   rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "uuid-utils";
   version = "0.16.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "aminalaee";
     repo = "uuid-utils";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5pGBc1+2Vx0nIwhLFBy/Mx5GLLzA7Oj4eWPPCfBV1v4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname src version;
+    inherit (finalAttrs) pname src version;
     hash = "sha256-o9fmecoYGu+UR0/Km6sGq5buVo8qHKnBSuvvfogmkx0=";
   };
 
@@ -50,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to Rust UUID";
     homepage = "https://github.com/aminalaee/uuid-utils";
-    changelog = "https://github.com/aminalaee/uuid-utils/releases/tag/${src.tag}";
+    changelog = "https://github.com/aminalaee/uuid-utils/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
