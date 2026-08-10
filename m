From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plumbum: deselect test_pgrep on Darwin
Date: Mon, 10 Aug 2026 10:27:37 +0000
Message-ID: <551087.patch.67807ad3b383@nixpkgs.nixlore.dev>
In-Reply-To: <551087@nixpkgs.nixlore.dev>
References: <551087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551087/commits/67807ad3b383217b38c39a7c1fc2ceb23884cc41
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-built Darwin ps lacks Apple's process-info entitlement, so
the STAT field is empty and list_processes() misparses rows, breaking
test_pgrep. Deselect it on Darwin until upstream fixes the parser.

Resolves #551001

Assisted-by: OpenCode + DeepSeek v4 Flash
---
 pkgs/development/python-modules/plumbum/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index 4b08a851a397..5a76e6881c49 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatch-vcs,
@@ -62,6 +63,10 @@ buildPythonPackage rec {
   pytestFlags = [
     # broken in nix env
     "--deselect=tests/test_local.py::TestLocalMachine::test_local"
+  ]
+  # HACK https://github.com/tomerfiliba/plumbum/issues/844
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--deselect=tests/test_local.py::TestLocalMachine::test_pgrep"
   ];
 
   meta = {
