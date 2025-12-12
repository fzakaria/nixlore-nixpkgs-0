From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.crocoddyl: enable __darwinAllowLocalNetworking to fix build without sandbox
Date: Fri, 12 Dec 2025 12:51:07 +0000
Message-ID: <470136.patch.e2d1c15d2ab0@nixpkgs.nixlore.dev>
In-Reply-To: <470136@nixpkgs.nixlore.dev>
References: <470136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470136/commits/e2d1c15d2ab01d29c44929276a2df4642622a912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crocoddyl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/crocoddyl/default.nix b/pkgs/development/python-modules/crocoddyl/default.nix
index 5e5e449899f0..e1cdfe7e311d 100644
--- a/pkgs/development/python-modules/crocoddyl/default.nix
+++ b/pkgs/development/python-modules/crocoddyl/default.nix
@@ -50,5 +50,7 @@ toPythonModule (
     pythonImportsCheck = [
       "crocoddyl"
     ];
+
+    __darwinAllowLocalNetworking = true;
   })
 )
