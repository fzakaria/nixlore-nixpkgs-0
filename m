From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyrate-limiter: cleanup
Date: Mon, 03 Nov 2025 05:26:36 +0000
Message-ID: <457990.patch.017b6667744e@nixpkgs.nixlore.dev>
In-Reply-To: <457990@nixpkgs.nixlore.dev>
References: <457990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457990/commits/017b6667744e1e65da3e9fbc18aa16d7c744e22c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrate-limiter/default.nix    | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index 3d15ac47bd26..c29fb157153e 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -2,14 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  filelock,
+
+  # build-system
   poetry-core,
+
+  # optional dependencies
+  filelock,
   psycopg,
   psycopg-pool,
+  redis,
+
+  # test
   pytestCheckHook,
   pytest-asyncio,
   pytest-xdist,
-  redis,
   redisTestHook,
 }:
 
@@ -56,11 +62,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyrate_limiter" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python Rate-Limiter using Leaky-Bucket Algorimth Family";
     homepage = "https://github.com/vutran1710/PyrateLimiter";
     changelog = "https://github.com/vutran1710/PyrateLimiter/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kranzes ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kranzes ];
   };
 }
