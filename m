From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.typish: modernize
Date: Sat, 25 Jul 2026 15:39:42 +0000
Message-ID: <545643.patch.089bbfc4e2f8@nixpkgs.nixlore.dev>
In-Reply-To: <545643@nixpkgs.nixlore.dev>
References: <545643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545643/commits/089bbfc4e2f89e7b54b1556e60517474101fc8ed
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typish/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typish/default.nix b/pkgs/development/python-modules/typish/default.nix
index ae67b8b3ca0e..f0eb2e85e5cc 100644
--- a/pkgs/development/python-modules/typish/default.nix
+++ b/pkgs/development/python-modules/typish/default.nix
@@ -8,15 +8,17 @@
   pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "typish";
   version = "1.9.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ramonhagenaars";
     repo = "typish";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LnOg1dVs6lXgPTwRYg7uJ3LCdExYrCxS47UEJxKHhVU=";
   };
 
@@ -47,8 +49,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for checking types of objects";
     homepage = "https://github.com/ramonhagenaars/typish";
-    changelog = "https://github.com/ramonhagenaars/typish/releases/tag/v${version}";
+    changelog = "https://github.com/ramonhagenaars/typish/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fmoda3 ];
   };
-}
+})
