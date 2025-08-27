From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.elixir-ls: 0.28.1 -> 0.29.3
Date: Wed, 27 Aug 2025 21:45:34 +0000
Message-ID: <437684.patch.14c0b5359f9c@nixpkgs.nixlore.dev>
In-Reply-To: <437684@nixpkgs.nixlore.dev>
References: <437684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437684/commits/14c0b5359f9cde9b9801a6daf2c7da053b8c2362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elixir-lsp/elixir-ls/releases/tag/v0.29.0
https://github.com/elixir-lsp/elixir-ls/releases/tag/v0.29.1
https://github.com/elixir-lsp/elixir-ls/releases/tag/v0.29.2
https://github.com/elixir-lsp/elixir-ls/releases/tag/v0.29.3
(cherry picked from commit 9f6404f58b19098798c878aa7deb36646f4756ca)
---
 .../beam-modules/elixir-ls/default.nix        | 12 ++-----
 .../beam-modules/elixir-ls/launch.sh.patch    | 33 +++++++------------
 2 files changed, 13 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
index eda8502395ad..8e8cd09c72c7 100644
--- a/pkgs/development/beam-modules/elixir-ls/default.nix
+++ b/pkgs/development/beam-modules/elixir-ls/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   elixir,
-  fetchpatch,
   fetchFromGitHub,
   makeWrapper,
   stdenv,
@@ -10,23 +9,16 @@
 
 stdenv.mkDerivation rec {
   pname = "elixir-ls";
-  version = "0.28.1";
+  version = "0.29.3";
 
   src = fetchFromGitHub {
     owner = "elixir-lsp";
     repo = "elixir-ls";
     rev = "v${version}";
-    hash = "sha256-r4P+3MPniDNdF3SG2jfBbzHsoxn826eYd2tsv6bJBoI=";
+    hash = "sha256-ikx0adlDrkUpMXPEbPtIsb2/1wcOt1jLwciVdBEKnss=";
   };
 
   patches = [
-    # fix elixir deterministic support https://github.com/elixir-lsp/elixir-ls/pull/1216
-    # remove > 0.28.1
-    (fetchpatch {
-      url = "https://github.com/elixir-lsp/elixir-ls/pull/1216.patch";
-      hash = "sha256-J1Q7XQXWYuCMq48e09deQU71DOElZ2zMTzrceZMky+0=";
-    })
-
     # patch wrapper script to remove elixir detection and inject necessary paths
     ./launch.sh.patch
   ];
diff --git a/pkgs/development/beam-modules/elixir-ls/launch.sh.patch b/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
index ebbac1997fa4..1e370ef0233e 100644
--- a/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
+++ b/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
@@ -1,8 +1,8 @@
 diff --git c/scripts/launch.sh w/scripts/launch.sh
-index 21afbb1e..8bc5c382 100755
+index d9c33952..8bc5c382 100755
 --- c/scripts/launch.sh
 +++ w/scripts/launch.sh
-@@ -1,125 +1,4 @@
+@@ -1,114 +1,4 @@
 -#!/bin/sh
 -# Actual launcher. This does the hard work of figuring out the best way
 -# to launch the language server or the debug adapter.
@@ -102,25 +102,14 @@ index 21afbb1e..8bc5c382 100755
 -            export_stdlib_path "mise which elixir"
 -        else
 -            >&2 echo "mise not found"
--            >&2 echo "Looking for rtx executable"
+-            >&2 echo "Looking for vfox executable"
 -
--            # Look for rtx executable
--            if command -v rtx >/dev/null 2>&1; then
--                >&2 echo "rtx executable found at $(command -v rtx), activating"
--                eval "$($(command -v rtx) env -s "$preferred_shell")"
--                export_stdlib_path "rtx which elixir"
+-            if command -v vfox >/dev/null 2>&1; then
+-                >&2 echo "vfox executable found at $(command -v vfox), activating"
+-                eval "$( $(command -v vfox) activate "$preferred_shell" )"
 -            else
--                >&2 echo "rtx not found"
--                >&2 echo "Looking for vfox executable"
--
--                # Look for vfox executable
--                if command -v vfox >/dev/null 2>&1; then
--                    >&2 echo "vfox executable found at $(command -v vfox), activating"
--                    eval "$($(command -v vfox) activate "$preferred_shell")"
--                else
--                    >&2 echo "vfox not found"
--                    export_stdlib_path "which elixir"
--                fi
+-                >&2 echo "vfox not found"
+-                export_stdlib_path "which elixir"
 -            fi
 -        fi
 -    fi
@@ -129,7 +118,7 @@ index 21afbb1e..8bc5c382 100755
  
  # In case that people want to tweak the path, which Elixir to use, or
  # whatever prior to launching the language server or the debug adapter, we
-@@ -138,29 +17,22 @@ fi
+@@ -127,29 +17,22 @@ fi
  # script so we can correctly configure the Erlang library path to
  # include the local .ez files, and then do what we were asked to do.
  
@@ -151,9 +140,9 @@ index 21afbb1e..8bc5c382 100755
  default_erl_opts="-kernel standard_io_encoding latin1 +sbwt none +sbwtdcpu none +sbwtdio none"
  
 -if [ "$preferred_shell" = "bash" ]; then
--  source "$dirname/exec.bash"
+-  . "$dirname/exec.bash"
 -elif [ "$preferred_shell" = "zsh" ]; then
--  source "$dirname/exec.zsh"
+-  . "$dirname/exec.zsh"
 -else
 -  if [ -z "$ELS_ELIXIR_OPTS" ]
 -  then
