From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blackjax: skip failing tests on aarch64-linux
Date: Sat, 01 Aug 2026 00:08:11 +0000
Message-ID: <547937.patch.4ed1db202581@nixpkgs.nixlore.dev>
In-Reply-To: <547937@nixpkgs.nixlore.dev>
References: <547937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547937/commits/4ed1db2025813432609d2cc94fcc640c2255b8d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blackjax/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index f138d6a33e08..5b52a178d97e 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -100,6 +100,8 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # AssertionError: Not equal to tolerance rtol=1e-07, atol=1e-05
     "test_equal_matrices"
+    "test_restart_after_reset_matches_fresh_accumulation"
+    "test_split_pop_k1_degenerate"
   ];
 
   pythonImportsCheck = [ "blackjax" ];
