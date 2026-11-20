From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pinocchio: propagate casadi and coal only when enabled
Date: Fri, 20 Nov 2026 19:15:03 +0000
Message-ID: <590967.patch.a0ad202668ba@nixpkgs.nixlore.dev>
In-Reply-To: <590967@nixpkgs.nixlore.dev>
References: <590967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590967/commits/a0ad202668ba4a590c135459e51d57a2716ffaa2
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinocchio/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pinocchio/default.nix b/pkgs/development/python-modules/pinocchio/default.nix
index 9044a4e3153b..adb7169ae044 100644
--- a/pkgs/development/python-modules/pinocchio/default.nix
+++ b/pkgs/development/python-modules/pinocchio/default.nix
@@ -27,12 +27,11 @@ toPythonModule (
       python
     ];
 
-    propagatedBuildInputs = [
-      casadi
-      coal
-    ]
-    ++ super.propagatedBuildInputs
-    ++ lib.optional buildStandalone pinocchio;
+    propagatedBuildInputs =
+      lib.optional pinocchio.casadiSupport casadi
+      ++ lib.optional pinocchio.collisionSupport coal
+      ++ super.propagatedBuildInputs
+      ++ lib.optional buildStandalone pinocchio;
 
     checkInputs = super.checkInputs ++ [
       matplotlib
