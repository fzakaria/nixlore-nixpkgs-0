From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-hg: remove Bashisms
Date: Sat, 06 Dec 2025 04:00:10 +0000
Message-ID: <468320.patch.549bbad1535d@nixpkgs.nixlore.dev>
In-Reply-To: <468320@nixpkgs.nixlore.dev>
References: <468320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468320/commits/549bbad1535de90b1d236fbd53a36ef49bb74f6b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be POSIX shell which would reduce closure size & increase
speed
---
 pkgs/build-support/fetchhg/nix-prefetch-hg | 30 ++++++++++------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/fetchhg/nix-prefetch-hg b/pkgs/build-support/fetchhg/nix-prefetch-hg
index 2199ccdbf4af..411b36bed68a 100755
--- a/pkgs/build-support/fetchhg/nix-prefetch-hg
+++ b/pkgs/build-support/fetchhg/nix-prefetch-hg
@@ -1,12 +1,12 @@
-#! /usr/bin/env bash
+#!/bin/sh
 set -e
 
-url=$1
-rev=$2
-expHash=$3
+url="$1"
+rev="$2"
+expHash="$3"
 
 hashType="${NIX_HASH_ALGO:-sha256}"
-hashFormat=${hashFormat:-"--base32"}
+hashFormat="${hashFormat:-"--base32"}"
 rev="${rev:-tip}"
 
 LOG() {
@@ -18,11 +18,11 @@ die() {
   exit 1
 }
 
-if [[ -z "$url" || "$url" == "--help" ]]; then
+if [ -z "$url" ] || [ "$url" = "--help" ]; then
     die "Usage: nix-prefetch-hg URL [rev [EXPECTED-HASH]]"
 fi
 
-if [[ "${fetchSubrepos:-0}" == 1 ]]; then
+if [ "${fetchSubrepos:-0}" -eq 1 ]; then
     subrepoClause=S
 else
     subrepoClause=
@@ -30,7 +30,7 @@ fi
 
 # If the hash was given, a file with that hash may already be in the
 # store.
-if [[ -n "$expHash" ]]; then
+if [ -n "$expHash" ]; then
     finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" hg-archive)
     if ! nix-store --check-validity "$finalPath" 2> /dev/null; then
         finalPath=
@@ -41,7 +41,7 @@ fi
 
 # If we don't know the hash or a path with that hash doesn't exist,
 # download the file and add it to the store.
-if [[ -z "$finalPath" ]]; then
+if [ -z "$finalPath" ]; then
     # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
     # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
     tmpPath="$(realpath "$(mktemp -d --tmpdir hg-checkout-tmp-XXXXXXXX)")"
@@ -50,7 +50,7 @@ if [[ -z "$finalPath" ]]; then
     tmpArchive="$tmpPath/hg-archive"
 
     # Perform the checkout.
-    if [[ "$url" != /* ]]; then
+    if [ "${url#/*}" = "$url" ]; then
       tmpClone="$tmpPath/hg-clone"
       hg clone -q -y -U "$url" "$tmpClone" >&2
     else
@@ -63,22 +63,20 @@ if [[ -z "$finalPath" ]]; then
 
     # Compute the hash.
     hash=$(nix-hash --type "$hashType" "$hashFormat" "$tmpArchive")
-    if [[ -z "$QUIET" ]]; then LOG "hash is $hash"; fi
+    if [ -z "$QUIET" ]; then LOG "hash is $hash"; fi
 
     # Add the downloaded file to the Nix store.
     finalPath=$(nix-store --add-fixed --recursive "$hashType" "$tmpArchive")
 
-    if [[ -n "$expHash" && "$expHash" != "$hash" ]]; then
+    if [ -n "$expHash" ] && [ "$expHash" != "$hash" ]; then
         die "ERROR: hash mismatch for URL \`$url'"
     fi
-
-
 fi
 
-if [[ -z "$QUIET" ]]; then LOG "path is $finalPath"; fi
+if [ -z "$QUIET" ]; then LOG "path is $finalPath"; fi
 
 echo "$hash"
 
-if [[ -n "$PRINT_PATH" ]]; then
+if [ -n "$PRINT_PATH" ]; then
     echo "$finalPath"
 fi
