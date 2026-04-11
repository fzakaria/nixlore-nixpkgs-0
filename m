From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdurl: modernize and fix upstream
Date: Sat, 11 Apr 2026 23:17:09 +0000
Message-ID: <509126.patch.31574f72caf4@nixpkgs.nixlore.dev>
In-Reply-To: <509126@nixpkgs.nixlore.dev>
References: <509126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509126/commits/31574f72caf44823b0faf149e5d07376117f3bc2
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch upstream to "executablebooks" (see the pypi page). It looks
like the maintainer (hukkin) moved the repo there at some point then
re-forked it back (likely for continued development).
- Specify that `flit-core` is the build system.
- Use finalAttrs instead of a recursive attribute set.
---
 pkgs/development/python-modules/mdurl/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mdurl/default.nix b/pkgs/development/python-modules/mdurl/default.nix
index 7c0ae0552ce6..6a4625e7aef9 100644
--- a/pkgs/development/python-modules/mdurl/default.nix
+++ b/pkgs/development/python-modules/mdurl/default.nix
@@ -6,19 +6,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mdurl";
   version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "hukkin";
+    owner = "executablebooks";
     repo = "mdurl";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-wxV8DKeTwKpFTUBuGTQXaVHc0eW1//Y+2V8Kgs85TDM=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -26,8 +26,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "URL utilities for markdown-it";
-    homepage = "https://github.com/hukkin/mdurl";
+    homepage = "https://github.com/executablebooks/mdurl";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
