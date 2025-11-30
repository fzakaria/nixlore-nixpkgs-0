From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.deltalake: use lib.concatAttrValues
Date: Sun, 30 Nov 2025 00:44:02 +0000
Message-ID: <466428.patch.402c01b708b0@nixpkgs.nixlore.dev>
In-Reply-To: <466428@nixpkgs.nixlore.dev>
References: <466428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466428/commits/402c01b708b08f610d1f756e3ca3cb60d1752418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltalake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index 452a6fa3330d..d8d568c45db7 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -79,7 +79,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-timeout
   ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
+  ++ lib.concatAttrValues optional-dependencies;
 
   preCheck = ''
     # For paths in test to work, we have to be in python dir
