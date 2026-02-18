From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyannote-metrics: fix build
Date: Wed, 18 Feb 2026 18:24:08 +0000
Message-ID: <491830.patch.b68a99e98ecb@nixpkgs.nixlore.dev>
In-Reply-To: <491830@nixpkgs.nixlore.dev>
References: <491830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491830/commits/b68a99e98ecb6d9e027ab98f2f349fc46e371405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version check failed because it imported typing-extensions, which was
not provided.
---
 pkgs/development/python-modules/pyannote-metrics/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index 1a62250667d8..e4242aad2130 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -17,6 +17,7 @@
   # undeclared cli dependencies
   docopt,
   tabulate,
+  typing-extensions,
 
   # tests
   pytestCheckHook,
@@ -57,6 +58,8 @@ buildPythonPackage rec {
     # Imported in pyannote/metrics/cli.py
     docopt
     tabulate
+    # Imporrted in pyannote/metrics/types.py
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "pyannote.metrics" ];
