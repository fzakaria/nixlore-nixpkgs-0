From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.asyncclick: skip failing tests
Date: Fri, 06 Feb 2026 16:13:53 +0000
Message-ID: <487673.patch.fd4f45616d29@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/fd4f45616d298e04ac16d1901817b5186b3ec55f
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncclick/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asyncclick/default.nix b/pkgs/development/python-modules/asyncclick/default.nix
index 3f3d49acc8c0..11508f2eedf9 100644
--- a/pkgs/development/python-modules/asyncclick/default.nix
+++ b/pkgs/development/python-modules/asyncclick/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
   disabledTests = [
     # AttributeError: 'Context' object has no attribute '_ctx_mgr'
     "test_context_pushing"
+    # https://github.com/python-trio/asyncclick/issues/47
+    "test_echo_via_pager"
   ];
 
   pythonImportsCheck = [ "asyncclick" ];
