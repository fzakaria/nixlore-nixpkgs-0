From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notonoto: fix build with recent fonttools
Date: Wed, 09 Sep 2026 16:16:59 +0000
Message-ID: <561650.patch.72a1b0a7bc0e@nixpkgs.nixlore.dev>
In-Reply-To: <561650@nixpkgs.nixlore.dev>
References: <561650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561650/commits/72a1b0a7bc0efa2505d8008659f9e563a5137cd3
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notonoto-35/package.nix         | 4 +++-
 pkgs/by-name/no/notonoto-console/package.nix    | 4 +++-
 pkgs/by-name/no/notonoto-hs-35/package.nix      | 4 +++-
 pkgs/by-name/no/notonoto-hs-console/package.nix | 4 +++-
 pkgs/by-name/no/notonoto-hs/package.nix         | 4 +++-
 pkgs/by-name/no/notonoto/package.nix            | 4 +++-
 6 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/notonoto-35/package.nix b/pkgs/by-name/no/notonoto-35/package.nix
index 6afc7772cca9..3b34c14628cc 100644
--- a/pkgs/by-name/no/notonoto-35/package.nix
+++ b/pkgs/by-name/no/notonoto-35/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-console/package.nix b/pkgs/by-name/no/notonoto-console/package.nix
index af1ea65fa978..2ef29bc61a58 100644
--- a/pkgs/by-name/no/notonoto-console/package.nix
+++ b/pkgs/by-name/no/notonoto-console/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs-35/package.nix b/pkgs/by-name/no/notonoto-hs-35/package.nix
index 8c1075613ace..4385c75544d9 100644
--- a/pkgs/by-name/no/notonoto-hs-35/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-35/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs-console/package.nix b/pkgs/by-name/no/notonoto-hs-console/package.nix
index 0d43b7764482..214ab47ea9ae 100644
--- a/pkgs/by-name/no/notonoto-hs-console/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-console/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
index eb680d2da876..e06dd3049c69 100644
--- a/pkgs/by-name/no/notonoto-hs/package.nix
+++ b/pkgs/by-name/no/notonoto-hs/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
index dcc5d175b8bc..5c761b9cf50c 100644
--- a/pkgs/by-name/no/notonoto/package.nix
+++ b/pkgs/by-name/no/notonoto/package.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
   # ttfautohint: unrecognized option '--epoch'
   postPatch = ''
     substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
+      --replace-fail 'fix_cmap_table(xml, style, variant)' \
+                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
   '';
 
   nativeBuildInputs = [
