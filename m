From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.archinfo: 9.2.154 -> 10.0.4
Date: Thu, 20 Aug 2026 23:03:08 +0000
Message-ID: <554851.patch.6454b1789ddc@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/6454b1789ddc968ae63693596379114ccff26bd7
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the architecture definitions in sync with angr.

https://github.com/angr/archinfo/releases/tag/v10.0.4

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/archinfo/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 6a047838ef0b..fa90d564821c 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  backports-strenum,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -8,9 +7,11 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "archinfo";
-  version = "9.2.154";
+  # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
+  # nixpkgs-update: no auto update
+  version = "10.0.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -18,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "angr";
     repo = "archinfo";
-    tag = "v${version}";
-    hash = "sha256-Vks7Rjd8x2zeHnJPs0laH56S4b8pnR1cK82SpK+XOgE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9RcBo7OEU6KUtYJNz3oaDCbdafdh2HqkLBKUS4+PKF0=";
   };
 
   build-system = [ setuptools ];
@@ -32,6 +33,9 @@ buildPythonPackage rec {
     description = "Classes with architecture-specific information";
     homepage = "https://github.com/angr/archinfo";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
   };
-}
+})
