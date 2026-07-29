From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna: skip failing tests
Date: Wed, 29 Jul 2026 23:07:52 +0000
Message-ID: <547243.patch.5d673155aafb@nixpkgs.nixlore.dev>
In-Reply-To: <547243@nixpkgs.nixlore.dev>
References: <547243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547243/commits/5d673155aafbb36b56ea498bfd6f425c204dce6a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 3332f7df0d87..d30d5955cef0 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -115,6 +115,12 @@ buildPythonPackage (finalAttrs: {
     "test_get_timeline_plot_with_killed_running_trials"
     # times out under load
     "test_optimize_with_progbar_timeout"
+
+    # pytest >= 9 leaves its logging handlers (including duplicate LogCaptureHandlers) attached to
+    # the `optuna` logger, breaking these assertions on handler state
+    "test_default_handler"
+    "test_filter_inf_trials_message"
+    "test_propagation"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # ValueError: Failed to start Kaleido subprocess. Error stream
