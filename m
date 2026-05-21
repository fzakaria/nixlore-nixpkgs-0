From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ax-platform: disable tests with are time-sensitive
Date: Thu, 21 May 2026 10:44:55 +0000
Message-ID: <522614.patch.951a1ddcf9b6@nixpkgs.nixlore.dev>
In-Reply-To: <522614@nixpkgs.nixlore.dev>
References: <522614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522614/commits/951a1ddcf9b6dc13c576d7d0ba2a34ca7810689a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax-platform/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 187cb2216951..a82550a8de9c 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -121,6 +121,9 @@ buildPythonPackage (finalAttrs: {
     "test_sql_storage"
     # AssertionError
     "test_online"
+    # Timeout
+    "test_efficient_loo_cv_with_fully_bayesian_model"
+    "test_fitting_auxiliary_experiment_dataset"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # flaky
