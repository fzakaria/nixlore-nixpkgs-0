From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] python3Packages.aiounifi: 86 -> 87
Date: Wed, 01 Oct 2025 12:33:02 +0000
Message-ID: <447720.patch.df1cfc815b88@nixpkgs.nixlore.dev>
In-Reply-To: <447720@nixpkgs.nixlore.dev>
References: <447720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447720/commits/df1cfc815b88dbf91cf0b97c7e02c52240ab5037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kane610/aiounifi/compare/v86...v87

Changelog: https://github.com/Kane610/aiounifi/releases/tag/v87
---
 pkgs/development/python-modules/aiounifi/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiounifi/default.nix b/pkgs/development/python-modules/aiounifi/default.nix
index 7ea8c9ae70d6..e616ce98ea3b 100644
--- a/pkgs/development/python-modules/aiounifi/default.nix
+++ b/pkgs/development/python-modules/aiounifi/default.nix
@@ -17,16 +17,16 @@
 
 buildPythonPackage rec {
   pname = "aiounifi";
-  version = "86";
+  version = "87";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
+  disabled = pythonOlder "3.13";
 
   src = fetchFromGitHub {
     owner = "Kane610";
     repo = "aiounifi";
     tag = "v${version}";
-    hash = "sha256-9SnNWJNfG0Z+XkZtth6yDRnPf0OiAHmiyTI0WQN+2SY=";
+    hash = "sha256-+aObnX82erFXAdQ5hdj/ebMj9Xm5ZCooprt+UensDpM=";
   };
 
   postPatch = ''
@@ -52,8 +52,6 @@ buildPythonPackage rec {
     trustme
   ];
 
-  pytestFlags = [ "--asyncio-mode=auto" ];
-
   pythonImportsCheck = [ "aiounifi" ];
 
   meta = with lib; {
