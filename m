From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-matter-server: only skip metadata check when built without dashboard
Date: Sun, 01 Nov 2026 00:17:24 +0000
Message-ID: <581599.patch.aa1339a7617f@nixpkgs.nixlore.dev>
In-Reply-To: <581599@nixpkgs.nixlore.dev>
References: <581599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581599/commits/aa1339a7617f3cae0c18394affd8be8e0211c660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-matter-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index 94d07f9c1e44..87d64f020f81 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -152,7 +152,7 @@ buildPythonPackage rec {
     "tests/server/ota/test_dcl.py"
   ];
 
-  env.dontCheckPythonMetadata = true;
+  env.dontCheckPythonMetadata = !withDashboard;
 
   meta = {
     changelog = "https://github.com/matter-js/python-matter-server/releases/tag/${src.tag}";
