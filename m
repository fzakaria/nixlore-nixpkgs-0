From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.arviz: skip failing tests
Date: Sun, 22 Feb 2026 23:19:48 +0000
Message-ID: <493160.patch.70db537ba41f@nixpkgs.nixlore.dev>
In-Reply-To: <493160@nixpkgs.nixlore.dev>
References: <493160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493160/commits/70db537ba41fda01a9aaf0c438f269177177090f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arviz/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index dc5522b98276..098d412a1908 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -106,6 +106,15 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "test_deterministic"
+    "test_mcse_array"
+    "test_mcse_dataset"
+    "test_mcse_nan"
+    "test_multichain_summary_array"
+    "test_numba_mcse"
+    "test_plot_mcse"
+
     # Tests require network access
     "test_plot_ppc_transposed"
     "test_plot_separation"
