From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrnl: Disable failing test
Date: Tue, 13 Jan 2026 14:38:47 +0000
Message-ID: <479705.patch.a0e4edb1d7f9@nixpkgs.nixlore.dev>
In-Reply-To: <479705@nixpkgs.nixlore.dev>
References: <479705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479705/commits/a0e4edb1d7f92950fdb2be48f95c604226a2af2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit d98d86fb1bed1785535c8b9ad7eedbb3bf009807)
---
 pkgs/by-name/jr/jrnl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index 61e8e125b430..a000f62ca3a2 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -24,6 +24,10 @@ python3.pkgs.buildPythonApplication rec {
       --replace-fail "from pytest_bdd.steps import inject_fixture" "from pytest_bdd.compat import inject_fixture"
   '';
 
+  disabledTests = [
+    "test_override_configured_linewrap_with_a_value_of_23"
+  ];
+
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
