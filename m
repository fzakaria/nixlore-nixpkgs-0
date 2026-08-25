From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biopandas: 0.5.1 -> 0.5.2; fix pandas 3.0 compatibility
Date: Tue, 25 Aug 2026 08:10:20 +0000
Message-ID: <556338.patch.8d57993a7d0a@nixpkgs.nixlore.dev>
In-Reply-To: <556338@nixpkgs.nixlore.dev>
References: <556338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556338/commits/8d57993a7d0aa9d0280954d10cfe32effe7ad467
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biopandas/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
index a0359051aa20..a1e42456348e 100644
--- a/pkgs/development/python-modules/biopandas/default.nix
+++ b/pkgs/development/python-modules/biopandas/default.nix
@@ -12,22 +12,16 @@
 
 buildPythonPackage rec {
   pname = "biopandas";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BioPandas";
     repo = "biopandas";
     tag = "v${version}";
-    hash = "sha256-dUeGjDDz9VA1NrFLGKy0ebaa+MU4c1tHi5YYkAspLRk=";
+    hash = "sha256-lHzezrx8WmkFdALDDZm7aaY5v8ELoofPrU/SlF7aS+I=";
   };
 
-  postPatch = ''
-    substituteInPlace biopandas/mmtf/pandas_mmtf.py --replace-fail \
-      'int(np.argwhere(np.array(model_indices) > ch_idx)[0]) + 1' \
-      'int(np.argwhere(np.array(model_indices) > ch_idx)[0][0]) + 1'
-  '';
-
   pythonRelaxDeps = [ "looseversion" ];
 
   build-system = [ setuptools ];
