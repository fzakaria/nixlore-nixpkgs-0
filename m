From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nifty8: skip failing test on darwin
Date: Sun, 21 Dec 2025 22:50:50 +0000
Message-ID: <473103.patch.235f03b54a72@nixpkgs.nixlore.dev>
In-Reply-To: <473103@nixpkgs.nixlore.dev>
References: <473103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473103/commits/235f03b54a72adb677997dc2a276185c64820b4a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nifty8/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index d97ba353fca6..687306ee4658 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage rec {
     # matplotlib/backend_bases.py", line 2654 in create_with_canvas
     "test_optimize_kl_domain_expansion"
     "test_plot_priorsamples"
+
+    # [XPASS(strict)] np.vdot inaccurate for single precision
+    "test_vdot"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
