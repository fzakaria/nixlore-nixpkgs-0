From: "Alp" <67732998+alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notonoto: fix builds with newer fonttools
Date: Sun, 13 Sep 2026 21:59:26 +0000
Message-ID: <563015.patch.d67f3320fdbd@nixpkgs.nixlore.dev>
In-Reply-To: <563015@nixpkgs.nixlore.dev>
References: <563015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563015/commits/d67f3320fdbd97864e277f07d1729c0fc3a2129f
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/no/notonoto-35/package.nix         | 4 ++++
 pkgs/by-name/no/notonoto-console/package.nix    | 4 ++++
 pkgs/by-name/no/notonoto-hs-35/package.nix      | 4 ++++
 pkgs/by-name/no/notonoto-hs-console/package.nix | 4 ++++
 pkgs/by-name/no/notonoto-hs/package.nix         | 4 ++++
 pkgs/by-name/no/notonoto/package.nix            | 4 ++++
 6 files changed, 24 insertions(+)

diff --git a/pkgs/by-name/no/notonoto-35/package.nix b/pkgs/by-name/no/notonoto-35/package.nix
index 6afc7772cca9..b0ac41a8dddd 100644
--- a/pkgs/by-name/no/notonoto-35/package.nix
+++ b/pkgs/by-name/no/notonoto-35/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-console/package.nix b/pkgs/by-name/no/notonoto-console/package.nix
index af1ea65fa978..21ff25d4c894 100644
--- a/pkgs/by-name/no/notonoto-console/package.nix
+++ b/pkgs/by-name/no/notonoto-console/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs-35/package.nix b/pkgs/by-name/no/notonoto-hs-35/package.nix
index 8c1075613ace..679f416bde49 100644
--- a/pkgs/by-name/no/notonoto-hs-35/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-35/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs-console/package.nix b/pkgs/by-name/no/notonoto-hs-console/package.nix
index 0d43b7764482..bf6971df8b72 100644
--- a/pkgs/by-name/no/notonoto-hs-console/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-console/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
index eb680d2da876..a6e5ed90ed58 100644
--- a/pkgs/by-name/no/notonoto-hs/package.nix
+++ b/pkgs/by-name/no/notonoto-hs/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
index dcc5d175b8bc..42393e76639b 100644
--- a/pkgs/by-name/no/notonoto/package.nix
+++ b/pkgs/by-name/no/notonoto/package.nix
@@ -30,6 +30,10 @@ stdenvNoCC.mkDerivation rec {
   postPatch = ''
     substituteInPlace fonttools_script.py \
       --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+    # fontTools now preserves cmap format 14 during merging; avoid appending it twice.
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'target_cmap.append(source_cmap_format_14)' \
+        'if target_cmap.find("cmap_format_14") is None: target_cmap.append(source_cmap_format_14)'
   '';
 
   nativeBuildInputs = [
