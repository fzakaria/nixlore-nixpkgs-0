From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli-bin: 0.42.0 -> 0.53.0
Date: Tue, 02 Jun 2026 09:25:22 +0000
Message-ID: <527065.patch.ab15f90c72f1@nixpkgs.nixlore.dev>
In-Reply-To: <527065@nixpkgs.nixlore.dev>
References: <527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527065/commits/ab15f90c72f13517a8cad887799d8ffdb84a0f83
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-gemini/gemini-cli/compare/v0.42.0..v0.53.0

- Update `ripgrep` patches for the new upstream implementation introduced in v0.44.0
- Add checks to ensure patches take effect
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 56 +++++++++++++++++-----
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index ad119644f36a..83bc2204f991 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.42.0";
+  version = "0.53.0";
 
   src = fetchzip {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini-cli-bundle.zip";
-    hash = "sha256-Qkb39ehFabpRGxqpl3wCzoK3A2z5TMnKswngLz6kP/s=";
+    hash = "sha256-KjB9EKRZYOi3yIPeFfo3oekH6teXPTcAy17Vmkj9Vn8=";
     stripRoot = false;
   };
 
@@ -33,24 +33,58 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   patchPhase = ''
     runHook prePatch
 
-    # chunk filenames contain unpredictable hashes, use glob to iterate
+    chunkCount=0
+    autoUpdatePatches=0
+    rgCandidatePathPatches=0
+    trustedPrefixPatches=0
+
+    # Chunk filenames contain unpredictable hashes, use glob to iterate
     for chunk in ./chunk-*.js; do
 
-      # disable auto-update
-      if grep -q 'enableAutoUpdate: {' "$chunk"; then
+      chunkCount=$((chunkCount + 1))
+
+      # Disable auto-update
+      if sed -n '/enableAutoUpdate: {/,/}/p' "$chunk" | grep -Fq 'default: true'; then
         sed -i '/enableAutoUpdate: {/,/}/ s/default: true/default: false/' "$chunk"
+        autoUpdatePatches=$((autoUpdatePatches + 1))
       fi
 
-      # use `ripgrep` from `nixpkgs`, more dependencies but prevent downloading incompatible binary on NixOS
-      # this workaround can be removed once the following upstream issue is resolved:
-      # https://github.com/google-gemini/gemini-cli/issues/11438
-      if grep -q 'await resolveExistingRgPath();' "$chunk"; then
-        substituteInPlace "$chunk" \
-          --replace-fail 'const existingPath = await resolveExistingRgPath();' 'const existingPath = "${lib.getExe ripgrep}";'
+      # Prefer the Nix ripgrep binary by prepending it to candidate paths
+      if grep -Fq 'const candidatePaths = [' "$chunk"; then
+        substituteInPlace "$chunk" --replace-fail \
+          'const candidatePaths = [' 'const candidatePaths = ["${lib.getExe ripgrep}", '
+        rgCandidatePathPatches=$((rgCandidatePathPatches + 1))
+      fi
+
+      # Trust the Nix store path by adding it to standard system prefixes
+      if grep -Fq 'const trustedPrefixes = [' "$chunk"; then
+        substituteInPlace "$chunk" --replace-fail \
+          'const trustedPrefixes = [' 'const trustedPrefixes = ["/nix/store", '
+        trustedPrefixPatches=$((trustedPrefixPatches + 1))
       fi
 
     done
 
+    if (( chunkCount == 0 )); then
+      echo "error: no chunk files found" >&2
+      exit 1
+    fi
+
+    if (( autoUpdatePatches == 0 )); then
+      echo "error: failed to patch auto-update default" >&2
+      exit 1
+    fi
+
+    if (( rgCandidatePathPatches == 0 )); then
+      echo "error: failed to patch ripgrep candidate paths" >&2
+      exit 1
+    fi
+
+    if (( trustedPrefixPatches == 0 )); then
+      echo "error: failed to patch trusted prefixes" >&2
+      exit 1
+    fi
+
     runHook postPatch
   '';
 
