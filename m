From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipx: fix tests on Darwin
Date: Sat, 01 Aug 2026 17:30:00 +0000
Message-ID: <548144.patch.f6627ccab6f0@nixpkgs.nixlore.dev>
In-Reply-To: <548144@nixpkgs.nixlore.dev>
References: <548144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548144/commits/f6627ccab6f094c2c7dd33b9bf4379e5383c6a4d
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long Darwin sandbox paths make pipx wrap the output asserted by
test_ensure_pipx_paths_global_reports_existing_configuration. Use a fixed
test terminal width to keep the assertion deterministic.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/development/python-modules/pipx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 963c57a081c6..80be54bde84e 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   argcomplete,
   buildPythonPackage,
   fetchFromGitHub,
@@ -131,6 +132,11 @@ buildPythonPackage (finalAttrs: {
     "test_shared_libs_create_preserves_pip_args"
   ];
 
+  # Keep long Darwin sandbox paths from wrapping literal test output.
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export COLUMNS=200
+  '';
+
   postInstall = ''
     installShellCompletion --cmd pipx \
       --bash <(register-python-argcomplete pipx --shell bash) \
