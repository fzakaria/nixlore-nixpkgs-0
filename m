From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.python-dotenv: use lib.concatAttrValues
Date: Sun, 30 Nov 2025 00:44:04 +0000
Message-ID: <466428.patch.1cb4ce7f45c9@nixpkgs.nixlore.dev>
In-Reply-To: <466428@nixpkgs.nixlore.dev>
References: <466428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466428/commits/1cb4ce7f45c9fa2cac2d96851411ecb2abad7fc9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-dotenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index 88832f7b6f1a..4aea6e6f48ef 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     pytestCheckHook
     sh
   ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
+  ++ lib.concatAttrValues optional-dependencies;
 
   preCheck = ''
     export PATH="$out/bin:$PATH"
