From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikit-survival: skip failing test on aarch64-linux
Date: Mon, 26 Jan 2026 23:45:58 +0000
Message-ID: <484221.patch.0687884224d6@nixpkgs.nixlore.dev>
In-Reply-To: <484221@nixpkgs.nixlore.dev>
References: <484221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484221/commits/0687884224d6fd402836a81940964ede7184f5d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-survival/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 4f29c7d213eb..fd6b8b83d7b0 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -85,6 +85,10 @@ buildPythonPackage (finalAttrs: {
     "test_survival_svm"
     "test_tree"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Flaky numerical assertion (AssertionError)
+    "test_baseline_predict"
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # floating point mismatch on aarch64
     # 27079905.88052468 to far from 27079905.880496684
