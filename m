From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbxplorer: 2.6.23 -> 2.6.25
Date: Thu, 10 Dec 2026 22:20:29 +0000
Message-ID: <600525.patch.8c85822a238b@nixpkgs.nixlore.dev>
In-Reply-To: <600525@nixpkgs.nixlore.dev>
References: <600525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600525/commits/8c85822a238b801296444808d0bdfc6238f99f81
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210222029.mWJQGl3D-DDI4uYVRVnjs4fs_IYAGBmLmDUhIha7V0s@z>

Changelog: https://github.com/btcpayserver/NBXplorer/compare/v2.6.23...v2.6.25
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nb/nbxplorer/deps.json   | 35 +++++++++++++++------------
 pkgs/by-name/nb/nbxplorer/package.nix |  4 +--
 2 files changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nb/nbxplorer/deps.json b/pkgs/by-name/nb/nbxplorer/deps.json
index a33459a77726..6174b31f40e0 100644
--- a/pkgs/by-name/nb/nbxplorer/deps.json
+++ b/pkgs/by-name/nb/nbxplorer/deps.json
@@ -1,18 +1,23 @@
 [
   {
     "pname": "Dapper",
-    "version": "2.1.79",
-    "hash": "sha256-QIGZ+vlnwhSl+nnVZ//s3uwFh/vKJ5kDpgGkmpMjhmw="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.14",
-    "hash": "sha256-zLk3g2vrYm9xgbV7R0uUOJsnZJ5Y9EMtlOOWek0rPLM="
+    "version": "10.0.16",
+    "hash": "sha256-owlG/m90U0CYZpJdQbYc4nSKKGofYTWrbRDYz+msbuU="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.14",
-    "hash": "sha256-9hnstCqkUQiUnbxPlPfZoZ8Re4bOtvfVYDPkbnJnYZ4="
+    "version": "10.0.16",
+    "hash": "sha256-+lI1As74uTJwJuZmDLQeY0NWcOcPb0C0ChUPZwvizAw="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.0",
+    "hash": "sha256-9iodXP39YqgxomnOPOxd/mzbG0JfOSXzFoNU3omT2Ps="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -20,19 +25,19 @@
     "hash": "sha256-asIXVFsAK7ELd/f+vLwhxYDdazqRTmf+fGJ4WFtcCeo="
   },
   {
-    "pname": "NBitcoin",
-    "version": "10.0.17",
-    "hash": "sha256-aUmn6R+diAhVFAA/cmuBIxI++tYPrsX7q4lEei6ikoI="
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.0",
+    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.20",
-    "hash": "sha256-uB0R7Tl7AZXp11lMrehACFnux3OBcF6GjnnHevv+4es="
+    "version": "10.0.24",
+    "hash": "sha256-H589BWOjDBUzgbevP1e6Nix1mEHUMlg0StgWJgk6WYk="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.12",
-    "hash": "sha256-QlOlmm95sYqR9BICScU2RTS9lhQywrSou8laXOmV0RU="
+    "version": "6.0.14",
+    "hash": "sha256-ASVl9FCxBJbXq6Da7Km156Swrojv+aV5aGDTxtA+pS4="
   },
   {
     "pname": "NETStandard.Library.Ref",
@@ -76,7 +81,7 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
   }
 ]
diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index bb4d6f37fcec..af4758f8be29 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "nbxplorer";
-  version = "2.6.23";
+  version = "2.6.25";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "NBXplorer";
     tag = "v${version}";
-    hash = "sha256-Zgv3ZIrUF1AzINbMzBk5yIAOU6noTWOD/VUolnQsoMA=";
+    hash = "sha256-lAd9eYaL1+7FBulpxGwsacY/6ntOnlSnOzbnXzfpix8=";
   };
 
   projectFile = "NBXplorer/NBXplorer.csproj";
