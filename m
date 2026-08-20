From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] python3Packages.pypcode: 3.3.3 -> 4.0.0
Date: Thu, 20 Aug 2026 23:03:07 +0000
Message-ID: <554851.patch.e0d41f2b03d3@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/e0d41f2b03d37048643422501f8e479a4cab06c0
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the version required by angr 10.

https://github.com/angr/pypcode/releases/tag/v4.0.0

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/pypcode/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
index ca01377ca14e..36895f73ace3 100644
--- a/pkgs/development/python-modules/pypcode/default.nix
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -6,19 +6,22 @@
   nanobind,
   pytest-cov-stub,
   pytestCheckHook,
+  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pypcode";
-  version = "3.3.3";
+  version = "4.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pypcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3Ee1n6TIbcihTwz1ihpn10gC1YsSlFO17Gj0QVya2A=";
+    hash = "sha256-OwnwgN2/MElH7SOwauS/hfVkgwAd0uMH0y00Ydkq+8I=";
   };
 
   build-system = [
@@ -48,6 +51,9 @@ buildPythonPackage (finalAttrs: {
       asl20
       zlib
     ];
-    maintainers = with lib.maintainers; [ feyorsh ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      feyorsh
+    ];
   };
 })
