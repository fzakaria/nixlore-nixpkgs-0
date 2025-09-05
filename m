From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.crocoddyl: enable __darwinAllowLocalNetworking to fix build without sandbox
Date: Fri, 05 Sep 2025 01:57:39 +0000
Message-ID: <440298.patch.e2d1c15d2ab0@nixpkgs.nixlore.dev>
In-Reply-To: <440298@nixpkgs.nixlore.dev>
References: <440298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440298/commits/e2d1c15d2ab01d29c44929276a2df4642622a912
X-GitHub-Login: MisileLab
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
