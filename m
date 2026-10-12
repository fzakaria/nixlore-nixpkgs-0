From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.archinfo: 9.2.154 -> 10.0.3
Date: Mon, 12 Oct 2026 09:56:28 +0000
Message-ID: <573135.patch.a87e8de80acb@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/a87e8de80acb03ad479592c238d19bc6c7e9607a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/archinfo/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 6a047838ef0b..7db2e83f11d7 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -1,25 +1,21 @@
 {
   lib,
-  backports-strenum,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "archinfo";
-  version = "9.2.154";
+  version = "10.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "angr";
     repo = "archinfo";
-    tag = "v${version}";
-    hash = "sha256-Vks7Rjd8x2zeHnJPs0laH56S4b8pnR1cK82SpK+XOgE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YQngKafRCnz0oaGKKruA+VY2k1A/P3g8ouOyiZWvkGs=";
   };
 
   build-system = [ setuptools ];
@@ -34,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
