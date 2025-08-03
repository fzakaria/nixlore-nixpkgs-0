From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] windows.mingw_w64_headers: Add updateScript and passthru tests
Date: Sun, 03 Aug 2025 01:55:39 +0000
Message-ID: <430515.patch.07e9cfea7cf1@nixpkgs.nixlore.dev>
In-Reply-To: <430515@nixpkgs.nixlore.dev>
References: <430515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430515/commits/07e9cfea7cf1481ba77618229ec29398c57a26cd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/windows/mingw-w64/default.nix |  5 --
 .../os-specific/windows/mingw-w64/headers.nix | 12 ++-
 pkgs/os-specific/windows/mingw-w64/update.nu  | 77 +++++++++++++++++++
 3 files changed, 85 insertions(+), 9 deletions(-)
 create mode 100755 pkgs/os-specific/windows/mingw-w64/update.nu

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 2ea83e49054b..d183f505b3c6 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -7,11 +7,6 @@
   crt ? stdenv.hostPlatform.libc,
 }:
 
-assert lib.assertOneOf "crt" crt [
-  "msvcrt"
-  "ucrt"
-];
-
 stdenv.mkDerivation {
   pname = "mingw-w64";
   inherit (mingw_w64_headers) version src meta;
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index 2cb86651fc86..033df0dd8a96 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -1,13 +1,10 @@
 {
   lib,
+  nixosTests,
   stdenvNoCC,
   fetchurl,
   crt ? stdenvNoCC.hostPlatform.libc,
 }:
-assert lib.assertOneOf "crt" crt [
-  "msvcrt"
-  "ucrt"
-];
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mingw_w64-headers";
   version = "12.0.0";
@@ -25,6 +22,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cd mingw-w64-headers
   '';
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) wine;
+    };
+    updateScript = ./update.nu;
+  };
+
   meta = {
     homepage = "https://www.mingw-w64.org/";
     downloadPage = "https://sourceforge.net/projects/mingw-w64/files/mingw-w64/mingw-w64-release/";
diff --git a/pkgs/os-specific/windows/mingw-w64/update.nu b/pkgs/os-specific/windows/mingw-w64/update.nu
new file mode 100755
index 000000000000..4862aae5e37e
--- /dev/null
+++ b/pkgs/os-specific/windows/mingw-w64/update.nu
@@ -0,0 +1,77 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i nu -p nushell nix
+
+use std/log
+
+def replace [ p: path old: string new: string ] {
+  open $p
+  | str replace $old $new
+  | save -f $p
+}
+
+def eval [ attr: string ] {
+  with-env {
+    NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM: 1
+  } {
+    nix eval -f ./. $attr --json
+  }
+  | from json
+}
+
+def main [] {
+  # List of all the link in the RSS feed for
+  # https://sourceforge.net/projects/mingw-w64/files/mingw-w64/mingw-w64-release/
+  let links = http get https://sourceforge.net/projects/mingw-w64/rss?path=/mingw-w64/mingw-w64-release/
+  | from xml
+  | get content.content.0
+  | where tag == item
+  | get content
+  | flatten
+  | where tag == title
+  | get content
+  | flatten
+  | get content
+
+  # Select only files ending in "tar.bz2", then select the largest value
+  # We only consider values with at least two digits cause they are at
+  # 13.0 and sorting strings doesn't work well if they aren't the same length
+  let newest = $links
+    | where { ($in | str ends-with "tar.bz2") and ($in =~ v[0-9][0-9]\.) }
+    | sort -r
+    | get 0
+
+  # Extract the newest version out of the URL
+  let new_version = $newest
+    | split column /
+    | get column4.0
+    | split column -
+    | get column3.0
+    | str replace .tar.bz2 ""
+    | str trim -c v
+
+  # Get the current version in the drv
+  let current_version = eval "windows.mingw_w64_headers.version"
+
+  if $new_version == $current_version {
+    log info "Current mingw-w64 version matches the latest, exiting..."
+    return
+  } else {
+    log info $"Current version is ($current_version)\nLatest version is ($new_version)"
+  }
+
+  # Get the current hash
+  let current_hash = eval "windows.mingw_w64_headers.src.outputHash"
+
+  # Set to the new version
+  replace ./pkgs/os-specific/windows/mingw-w64/headers.nix $current_version $new_version
+
+  # The nix derivation creates the URL from the version, so just grab that.
+  let new_url = eval "windows.mingw_w64_headers.src.url"
+
+  # Prefetch to get the new hash
+  let new_hash = nix-prefetch-url --type sha256 $new_url
+  | nix hash to-sri --type sha256 $in
+
+  # Set the hash
+  replace ./pkgs/os-specific/windows/mingw-w64/headers.nix $current_hash $new_hash
+}
