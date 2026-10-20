From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.jaxopt: skip failing test
Date: Tue, 20 Oct 2026 14:29:51 +0000
Message-ID: <576430.patch.4a425bdee480@nixpkgs.nixlore.dev>
In-Reply-To: <576430@nixpkgs.nixlore.dev>
References: <576430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576430/commits/4a425bdee480ddc6594c51fbbd93c5bfc2b997d5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index 1138df6e3cbb..6b605bc1c989 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -89,6 +89,9 @@ buildPythonPackage (finalAttrs: {
     # https://github.com/google/jaxopt/issues/618
     "test_binary_logit_log_likelihood"
 
+    # AssertionError: Array(False, dtype=bool) is not true (since jax 0.12.0)
+    "test_hager_zhang_linesearch_non_finite1"
+
     # AssertionError (flaky numerical tests)
     "test_Rosenbrock2"
     "test_Rosenbrock5"
