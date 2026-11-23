From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.valkey: use finalAttrs
Date: Mon, 23 Nov 2026 18:31:48 +0000
Message-ID: <592210.patch.58a05f6ce0c2@nixpkgs.nixlore.dev>
In-Reply-To: <592210@nixpkgs.nixlore.dev>
References: <592210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592210/commits/58a05f6ce0c2329ffca3e855160f315c8a143f15
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/valkey/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 3240daf474aa..139e60930259 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -26,7 +26,7 @@
   uvloop,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "valkey";
   version = "6.2.0";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey-py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xGQvJwDu3SYuGhaB/WNaorV+AGXxceKPMxptQhsTlPY=";
   };
 
@@ -76,7 +76,7 @@ buildPythonPackage rec {
     ujson
     uvloop
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestMarks = [
     "onlycluster"
@@ -110,8 +110,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for Redis key-value store";
     homepage = "https://github.com/valkey-io/valkey-py";
-    changelog = "https://github.com/valkey-io/valkey-py/releases/tag/${src.tag}";
+    changelog = "https://github.com/valkey-io/valkey-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
