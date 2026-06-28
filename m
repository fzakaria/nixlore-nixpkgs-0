From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-ros-domain-id-coordinator: fetch correct tag
Date: Sun, 28 Jun 2026 15:46:14 +0000
Message-ID: <536342.patch.958d21d0da32@nixpkgs.nixlore.dev>
In-Reply-To: <536342@nixpkgs.nixlore.dev>
References: <536342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536342/commits/958d21d0da32b22292e9512fdf3579fb72f32ece
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-ros-domain-id-coordinator/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
index 02ffcfc4fe5a..7fd25130331d 100644
--- a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
+++ b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
@@ -11,7 +11,7 @@
   setuptools,
   writableTmpDirAsHomeHook,
 }:
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "colcon-ros-domain-id-coordinator";
   version = "0.2.4";
   pyproject = true;
@@ -19,8 +19,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-ros-domain-id-coordinator";
-    tag = "0.2.1";
-    hash = "sha256-8DTpixa5ZGuSOpmwoeJgxLQI+17XheLxPWcJymE0GqM=";
+    tag = finalAttrs.version;
+    hash = "sha256-B7BBBng/fODqVtneVgjoPgU6Cyon66PQa2QcGuRLfFU=";
   };
   build-system = [ setuptools ];
 
@@ -51,4 +51,4 @@ buildPythonPackage {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ guelakais ];
   };
-}
+})
