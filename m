From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python3Packages.aioipp: 0.21.2 -> 0.22.0
Date: Tue, 08 Dec 2026 00:26:58 +0000
Message-ID: <599026.patch.901c466fafce@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/901c466fafce1267a74795a1e794a6467ac959ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brianegge/aioipp/compare/0.21.2...0.22.0

Changelog: https://github.com/brianegge/aioipp/releases/tag/0.22.0
---
 pkgs/development/python-modules/aioipp/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index 04a2d860755c..c28973e7e800 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.21.2";
+  version = "0.22.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,9 +27,15 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-9a6qPRSn8NEk7QF/nWWiku2rh053AqHbbD/aRMYFPAM=";
+    hash = "sha256-3Y++bQKioPJC8saiIPZLxCQZwcjRO4bJZwPkuPRbe4c=";
   };
 
+  postPatch = ''
+    # https://github.com/brianegge/aioipp/pull/111
+    substituteInPlace tests/test_tls_errors.py \
+      --replace-fail 'if TYPE_CHECKING:' 'if True:'
+  '';
+
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ poetry-core ];
