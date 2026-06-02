From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biopandas: fix numpy 2.4 compatibility
Date: Tue, 02 Jun 2026 06:34:56 +0000
Message-ID: <526993.patch.3b18e6312207@nixpkgs.nixlore.dev>
In-Reply-To: <526993@nixpkgs.nixlore.dev>
References: <526993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526993/commits/3b18e631220768e8d6d50a80a26ed7a84183f247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29da54e3707f737aa8bda463bf2a4ff17b9edf34)
---
 pkgs/development/python-modules/biopandas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
index 98de452073da..a0359051aa20 100644
--- a/pkgs/development/python-modules/biopandas/default.nix
+++ b/pkgs/development/python-modules/biopandas/default.nix
@@ -22,6 +22,12 @@ buildPythonPackage rec {
     hash = "sha256-dUeGjDDz9VA1NrFLGKy0ebaa+MU4c1tHi5YYkAspLRk=";
   };
 
+  postPatch = ''
+    substituteInPlace biopandas/mmtf/pandas_mmtf.py --replace-fail \
+      'int(np.argwhere(np.array(model_indices) > ch_idx)[0]) + 1' \
+      'int(np.argwhere(np.array(model_indices) > ch_idx)[0][0]) + 1'
+  '';
+
   pythonRelaxDeps = [ "looseversion" ];
 
   build-system = [ setuptools ];
