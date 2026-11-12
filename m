From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.clr-loader: drop test_coreclr_properties substitution
Date: Thu, 12 Nov 2026 21:38:58 +0000
Message-ID: <587386.patch.2c1b9fae9bbb@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/2c1b9fae9bbb8e4211184eaacb37727501312a55
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It added an example_netstandard fixture parameter that the 0.3.1 test
body never uses; the tests pass without it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/clr-loader/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 2581bef1079a..c31b672025ab 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -23,10 +23,6 @@ let
   postPatch = ''
     echo '<Project><PropertyGroup><Version/></PropertyGroup></Project>' > \
       Directory.Build.props
-
-    substituteInPlace tests/test_common.py \
-      --replace-fail 'def test_coreclr_properties(example_netcore: Path):' \
-        'def test_coreclr_properties(example_netcore: Path, example_netstandard: Path):'
   '';
 
   # This buildDotnetModule is used only to get nuget sources, the actual
