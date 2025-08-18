From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holoviews: disable broken test on Darwin
Date: Mon, 18 Aug 2025 21:00:37 +0000
Message-ID: <434829.patch.2fe4be31515a@nixpkgs.nixlore.dev>
In-Reply-To: <434829@nixpkgs.nixlore.dev>
References: <434829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434829/commits/2fe4be31515a72c539c3be2b4f280a5ffabb465c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_categorical_axis_fontsize_both fails due to rendering differences.
---
 pkgs/development/python-modules/holoviews/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index 32ebe97d7a40..77886f1dcc36 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -76,6 +77,10 @@ buildPythonPackage rec {
 
     # ModuleNotFoundError: No module named 'param'
     "test_no_blocklist_imports"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fails due to font rendering differences
+    "test_categorical_axis_fontsize_both"
   ];
 
   pythonImportsCheck = [ "holoviews" ];
