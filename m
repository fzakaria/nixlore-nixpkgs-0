From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aligator: enable __darwinAllowLocalNetworking to fix build without sandbox
Date: Fri, 12 Dec 2025 12:51:08 +0000
Message-ID: <470136.patch.a053a2e3ebb0@nixpkgs.nixlore.dev>
In-Reply-To: <470136@nixpkgs.nixlore.dev>
References: <470136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470136/commits/a053a2e3ebb01d337651dedd99ec01e875ef8e21
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aligator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aligator/default.nix b/pkgs/development/python-modules/aligator/default.nix
index 6ef954f53a0e..92527f7a5ed8 100644
--- a/pkgs/development/python-modules/aligator/default.nix
+++ b/pkgs/development/python-modules/aligator/default.nix
@@ -50,5 +50,7 @@ toPythonModule (
     pythonImportsCheck = [
       "aligator"
     ];
+
+    __darwinAllowLocalNetworking = true;
   })
 )
