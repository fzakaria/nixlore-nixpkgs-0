From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyhomee: use finalAttrs
Date: Tue, 27 Oct 2026 18:10:58 +0000
Message-ID: <579740.patch.83bbae377760@nixpkgs.nixlore.dev>
In-Reply-To: <579740@nixpkgs.nixlore.dev>
References: <579740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579740/commits/83bbae3777608887a03921870ccf7f626e71cd2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhomee/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyhomee/default.nix b/pkgs/development/python-modules/pyhomee/default.nix
index cca880cadc87..5c25c58a9e49 100644
--- a/pkgs/development/python-modules/pyhomee/default.nix
+++ b/pkgs/development/python-modules/pyhomee/default.nix
@@ -7,7 +7,7 @@
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyhomee";
   version = "1.4.7";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Taraman17";
     repo = "pyHomee";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/qLs/ZmGc0N3Fs78Jbd0SbeMMf/gzMrXmrbeBFc7O6k=";
   };
 
@@ -32,10 +32,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/Taraman17/pyHomee/releases/tag/${src.tag}";
+    changelog = "https://github.com/Taraman17/pyHomee/releases/tag/${finalAttrs.src.tag}";
     description = "Python library to interact with homee";
     homepage = "https://github.com/Taraman17/pyHomee";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
