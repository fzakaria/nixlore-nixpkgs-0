From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.pytest-examples: fix build w/ latest ruff
Date: Thu, 30 Jul 2026 22:40:06 +0000
Message-ID: <547573.patch.5b4655232a2e@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/5b4655232a2e74c8fa2b8f44a86eac11fa8336ba
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/pydantic/pytest-examples/issues/69
Unbreaks lasuite-docs, amongst others on staging-nixos.
---
 pkgs/development/python-modules/pytest-examples/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index 54ab8c681969..286b11617cc7 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -53,6 +53,11 @@ buildPythonPackage rec {
     "test_black_error"
     "test_black_error_dot_space"
     "test_black_error_multiline"
+    # Breaks with ruff 0.16.
+    # https://github.com/pydantic/pytest-examples/issues/69
+    "test_ruff_ok"
+    "test_ruff_error"
+    "test_ruff_config"
   ];
 
   disabledTestPaths = [
