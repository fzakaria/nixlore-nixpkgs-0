From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] piper-tts: add withZh for Chinese voice synthesis
Date: Mon, 27 Jul 2026 15:40:47 +0000
Message-ID: <546341.patch.234508d0f146@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/234508d0f14641da13151b3a490629cdaf1e8ecc
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a withZh flag pulling in g2pw, sentence-stream, unicode-rbnf, and
torch. Package the g2pW model and its bert-base-chinese tokenizer
dependency separately under g2pw-model/, since piper needs them at
runtime rather than build time. Add add-download-flag.patch so piper
can be pointed at where the g2pW model lives..

Replace updateScript with update-piper-tts.sh, which bumps piper-tts
itself via nix-update and then runs g2pw-model's own update script to
bump the g2pW/bert-base-chinese pins.

Assisted-by: Claude Sonnet 5 Medium
---
 .../pi/piper-tts/add-download-flag.patch      |  30 +++
 .../bert-base-chinese-tokenizer.nix           |  47 +++++
 .../pi/piper-tts/g2pw-model/default.nix       |  60 ++++++
 .../piper-tts/g2pw-model/update-g2pw-model.sh | 185 ++++++++++++++++++
 pkgs/by-name/pi/piper-tts/package.nix         |  23 ++-
 pkgs/by-name/pi/piper-tts/update-piper-tts.sh |  28 +++
 6 files changed, 370 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pi/piper-tts/add-download-flag.patch
 create mode 100644 pkgs/by-name/pi/piper-tts/g2pw-model/bert-base-chinese-tokenizer.nix
 create mode 100644 pkgs/by-name/pi/piper-tts/g2pw-model/default.nix
 create mode 100755 pkgs/by-name/pi/piper-tts/g2pw-model/update-g2pw-model.sh
 create mode 100755 pkgs/by-name/pi/piper-tts/update-piper-tts.sh

diff --git a/pkgs/by-name/pi/piper-tts/add-download-flag.patch b/pkgs/by-name/pi/piper-tts/add-download-flag.patch
new file mode 100644
index 000000000000..da427ffee0b9
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/add-download-flag.patch
@@ -0,0 +1,30 @@
+diff --git a/src/piper/__main__.py b/src/piper/__main__.py
+index f825570..bc7648b 100644
+--- a/src/piper/__main__.py
++++ b/src/piper/__main__.py
+@@ -96,6 +96,12 @@ def main() -> None:
+         help="Data directory to check for voice models (default: current directory)",
+     )
+     #
++    parser.add_argument(
++        "--download-dir",
++        "--download_dir",
++        help="Directory for downloadable resources like the Chinese g2pW model (default: current directory)",
++    )
++    #
+     parser.add_argument(
+         "--debug", action="store_true", help="Print DEBUG messages to console"
+     )
+@@ -146,7 +152,11 @@ def main() -> None:
+ 
+     # Load voice
+     _LOGGER.debug("Loading voice: '%s'", model_path)
+-    voice = PiperVoice.load(model_path, use_cuda=args.cuda)
++    voice = PiperVoice.load(
++        model_path, 
++        use_cuda=args.cuda,
++        download_dir=args.download_dir,
++    )
+     syn_config = SynthesisConfig(
+         speaker_id=args.speaker,
+         length_scale=args.length_scale,
diff --git a/pkgs/by-name/pi/piper-tts/g2pw-model/bert-base-chinese-tokenizer.nix b/pkgs/by-name/pi/piper-tts/g2pw-model/bert-base-chinese-tokenizer.nix
new file mode 100644
index 000000000000..1027b980025d
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/g2pw-model/bert-base-chinese-tokenizer.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+stdenv.mkDerivation {
+  pname = "bert-base-chinese-tokenizer";
+  version = "0.0.0";
+
+  srcs =
+    let
+      rev = "8f23c25b06e129b6c986331a13d8d025a92cf0ea";
+    in
+    [
+      (fetchurl {
+        url = "https://huggingface.co/google-bert/bert-base-chinese/resolve/${rev}/config.json";
+        hash = "sha256-iK92LPsV+pzhg8hNy/3J1jUZa6Y13+gfJl/dIdZ/TEw=";
+      })
+      (fetchurl {
+        url = "https://huggingface.co/google-bert/bert-base-chinese/resolve/${rev}/vocab.txt";
+        hash = "sha256-RbusazQcMZrcmKUyUyiC6Rqc78AymqV7rJrnYcJ7KRw=";
+      })
+      (fetchurl {
+        url = "https://huggingface.co/google-bert/bert-base-chinese/resolve/${rev}/tokenizer_config.json";
+        hash = "sha256-D20T5vTab54k8iraa8O+VxEj2FjXwMBainzVWpwjwug=";
+      })
+    ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    for s in $srcs; do
+      cp "$s" "$out/$(stripHash "$s")"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "This model has been pre-trained for Chinese, training and random input masking has been applied independently to word pieces (as in the original BERT paper).";
+    homepage = "https://huggingface.co/google-bert/bert-base-chinese";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/by-name/pi/piper-tts/g2pw-model/default.nix b/pkgs/by-name/pi/piper-tts/g2pw-model/default.nix
new file mode 100644
index 000000000000..15131502cefe
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/g2pw-model/default.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  fetchzip,
+  callPackage,
+  lib,
+}:
+let
+  rev = "4233bf9edeff6676c01cfadd304c6806e52f1e44";
+
+  bertTokenizer = callPackage ./bert-base-chinese-tokenizer.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "g2pw-model";
+  version = "0.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://huggingface.co/datasets/rhasspy/piper-checkpoints/resolve/${rev}/zh/zh_CN/_resources/g2pw.tar.gz";
+    hash = "sha256-c1gkiM6L1QH+p++q2qukgUA12A5jJmAWMtAKsTvENLo=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace config.py \
+        --replace-fail "model_source = 'bert-base-chinese'" "model_source = '${bertTokenizer}'"
+
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    # Not reachable directly via `nix-update g2pwModel -u` — g2pwModel
+    # isn't a top-level attribute in all-packages.nix, only a `let`
+    # binding inside piper-tts's package.nix. It's updated as a step
+    # of piper-tts's own updateScript: `nix-update piper-tts -u`.
+    # This script also handles bert-base-chinese-tokenizer.nix.
+    updateScript = [ ./update-g2pw-model.sh ];
+  };
+
+  meta = {
+    description = "G2pW model used for Chinese voices in piper";
+    homepage = "https://huggingface.co/datasets/rhasspy/piper-checkpoints";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/pi/piper-tts/g2pw-model/update-g2pw-model.sh b/pkgs/by-name/pi/piper-tts/g2pw-model/update-g2pw-model.sh
new file mode 100755
index 000000000000..6a54446407f0
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/g2pw-model/update-g2pw-model.sh
@@ -0,0 +1,185 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+# shellcheck shell=bash
+#
+# Updates two independent upstream pins, one per file:
+#   - default.nix:                     rhasspy/piper-checkpoints (dataset) -> zh/zh_CN/_resources/g2pw.tar.gz
+#   - bert-base-chinese-tokenizer.nix: google-bert/bert-base-chinese        -> config.json / vocab.txt / tokenizer_config.json
+#
+# Each is checked and updated independently, since they're unrelated
+# upstream repos that move on their own schedules. Splitting them into
+# their own files means each just has a plain `rev`, no naming clash.
+#
+# Hash-line lookup uses `nix-instantiate --eval`, not regex: the fetcher
+# (fetchurl/fetchzip) in each file is swapped for a probe function that
+# reports `builtins.unsafeGetAttrPos "hash"` for its own call site, so
+# we edit the exact line Nix says `hash` is on, instead of pattern-
+# matching "the line after a URL containing X" against source text.
+#
+# `rev` and `hash` in a given file must move together: probing happens
+# against the untouched original (line numbers don't depend on rev's
+# value, so this is safe to do before writing anything), then every
+# fallible step (probing, prefetching, hashing) runs against a scratch
+# copy. The real file is only overwritten by a single `mv` once that
+# pin's whole update has succeeded — never left half-edited.
+#
+# Implements the "commit" supportedFeatures contract: on success prints
+# a JSON array describing what changed.
+set -euo pipefail
+
+script_dir="$(cd "$(dirname "$0")" && pwd)"
+cd "$script_dir"
+
+# pkgs/by-name/pi/piper-tts/g2pw-model -> up 5 levels -> nixpkgs root
+nixpkgs_root="$(cd "$script_dir/../../../../.." && pwd)"
+
+g2pw_file="default.nix"
+bert_file="bert-base-chinese-tokenizer.nix"
+changed_attrs=()
+changed_files=()
+
+work=$(mktemp -d)
+trap 'rm -rf "$work"' EXIT
+
+sri_of_url() {
+    # $1 = url, $2 = "--unpack" or ""
+    local url="$1" unpack="${2:-}"
+    local base32
+    base32=$(nix-prefetch-url $unpack --type sha256 "$url" 2>/dev/null | tail -1)
+    nix hash convert --hash-algo sha256 --to sri "$base32"
+}
+
+# Evaluates $file with its $fetcher_attr (fetchurl/fetchzip) replaced by a
+# probe. The probe doesn't fetch anything: for every call site it traces
+# "PROBEHASH <line> <url>" (the line `hash` is on, plus the url being
+# fetched, so callers can tell multiple call sites apart) and returns
+# null in its place, so evaluation carries on to the next call site
+# instead of stopping dead at the first one.
+#
+# Built via placeholder substitution rather than direct bash
+# interpolation, because both Nix and bash use `${...}` — interpolating
+# $file straight into the Nix source next to Nix's own `${rev}` would be
+# exactly the kind of ambiguous-quoting mess that broke the perl version.
+probe_hash_lines() {
+    local file="$1" fetcher_attr="$2"
+    local expr='
+      let
+        pkgs = import <nixpkgs> { };
+        probe = args:
+          builtins.trace
+            "PROBEHASH ${toString (builtins.unsafeGetAttrPos "hash" args).line} ${args.url}"
+            null;
+      in
+        pkgs.callPackage ./__FILE__ { __FETCHER__ = probe; }
+    '
+    expr="${expr//__FILE__/$file}"
+    expr="${expr//__FETCHER__/$fetcher_attr}"
+    NIX_PATH="nixpkgs=$nixpkgs_root" nix-instantiate --eval --strict --expr "$expr" 2>&1 >/dev/null |
+        grep -oP 'PROBEHASH \K.*' || true
+}
+
+# Replaces the hash on a known line number and verifies the line
+# actually changed — a no-op match here means the line number was
+# wrong, and that should be a hard failure, not a silent success.
+update_hash_at_line() {
+    local file="$1" line="$2" new_hash="$3"
+    local after
+    sed -i "${line}s|hash = \"[^\"]*\";|hash = \"${new_hash}\";|" "$file"
+    after=$(sed -n "${line}p" "$file")
+    if [[ "$after" != *"hash = \"${new_hash}\";"* ]]; then
+        echo "ERROR: line ${line} in ${file} does not contain the expected hash after substitution (got: ${after})" >&2
+        exit 1
+    fi
+}
+
+### g2pW model (rhasspy/piper-checkpoints) ###################################
+
+old_g2pw_rev=$(grep -oP 'rev = "\K[a-f0-9]+' "$g2pw_file" | head -1)
+new_g2pw_rev=$(curl -sfL "https://huggingface.co/api/datasets/rhasspy/piper-checkpoints" | jq -r '.sha')
+
+if [[ -n "$new_g2pw_rev" && "$new_g2pw_rev" != "null" && "$new_g2pw_rev" != "$old_g2pw_rev" ]]; then
+    echo "g2pW model: ${old_g2pw_rev} -> ${new_g2pw_rev}" >&2
+
+    # Probe against the untouched original — line numbers don't depend
+    # on rev's value, so this is safe before any write happens.
+    probed=$(probe_hash_lines "$g2pw_file" fetchzip)
+    line=${probed%% *}
+    if [[ -z "$line" ]]; then
+        echo "ERROR: could not locate the fetchzip call site in $g2pw_file" >&2
+        exit 1
+    fi
+
+    g2pw_url="https://huggingface.co/datasets/rhasspy/piper-checkpoints/resolve/${new_g2pw_rev}/zh/zh_CN/_resources/g2pw.tar.gz"
+    new_g2pw_hash=$(sri_of_url "$g2pw_url" "--unpack")
+
+    cp "$g2pw_file" "$work/$g2pw_file"
+    sed -i "s|rev = \"${old_g2pw_rev}\";|rev = \"${new_g2pw_rev}\";|" "$work/$g2pw_file"
+    if ! grep -qF "rev = \"${new_g2pw_rev}\";" "$work/$g2pw_file"; then
+        echo "ERROR: failed to update rev in $g2pw_file (old_rev '${old_g2pw_rev}' not found?)" >&2
+        exit 1
+    fi
+    update_hash_at_line "$work/$g2pw_file" "$line" "$new_g2pw_hash"
+
+    mv "$work/$g2pw_file" "$g2pw_file"
+
+    changed_attrs+=("g2pwModel")
+    changed_files+=("$(pwd)/${g2pw_file}")
+fi
+
+### bert-base-chinese tokenizer ##############################################
+
+old_bert_rev=$(grep -oP 'rev = "\K[a-f0-9]+' "$bert_file")
+new_bert_rev=$(curl -sfL "https://huggingface.co/api/models/google-bert/bert-base-chinese" | jq -r '.sha')
+
+if [[ -n "$new_bert_rev" && "$new_bert_rev" != "null" && "$new_bert_rev" != "$old_bert_rev" ]]; then
+    echo "bert-base-chinese: ${old_bert_rev} -> ${new_bert_rev}" >&2
+
+    probed=$(probe_hash_lines "$bert_file" fetchurl)
+    if [[ -z "$probed" ]]; then
+        echo "ERROR: could not locate any fetchurl call sites in $bert_file" >&2
+        exit 1
+    fi
+
+    # Resolve every (line, hash) pair before touching any file — all
+    # three network fetches must succeed before we write anything.
+    declare -A bert_line bert_hash
+    for fname in config.json vocab.txt tokenizer_config.json; do
+        match=$(grep -F "/${fname}" <<<"$probed" || true)
+        line=${match%% *}
+        if [[ -z "$line" ]]; then
+            echo "ERROR: no fetchurl call site found for $fname in $bert_file" >&2
+            exit 1
+        fi
+        bert_line[$fname]="$line"
+        bert_hash[$fname]=$(sri_of_url "https://huggingface.co/google-bert/bert-base-chinese/resolve/${new_bert_rev}/${fname}")
+    done
+
+    cp "$bert_file" "$work/$bert_file"
+    sed -i "s|rev = \"${old_bert_rev}\";|rev = \"${new_bert_rev}\";|" "$work/$bert_file"
+    if ! grep -qF "rev = \"${new_bert_rev}\";" "$work/$bert_file"; then
+        echo "ERROR: failed to update rev in $bert_file (old_rev '${old_bert_rev}' not found?)" >&2
+        exit 1
+    fi
+    for fname in config.json vocab.txt tokenizer_config.json; do
+        update_hash_at_line "$work/$bert_file" "${bert_line[$fname]}" "${bert_hash[$fname]}"
+    done
+
+    mv "$work/$bert_file" "$bert_file"
+
+    changed_attrs+=("bert-base-chinese-tokenizer")
+    changed_files+=("$(pwd)/${bert_file}")
+fi
+
+if [[ ${#changed_attrs[@]} -eq 0 ]]; then
+    echo "[]"
+    exit 0
+fi
+
+jq -n \
+    --arg attrPath "g2pwModel" \
+    --arg body "Updated: $(
+        IFS=,
+        echo "${changed_attrs[*]}"
+    )" \
+    --argjson files "$(printf '%s\n' "${changed_files[@]}" | jq -R . | jq -s .)" \
+    '[{attrPath: $attrPath, files: $files, commitBody: $body}]'
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 025dcac684f2..b4672ffe8d6d 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   testers,
-  nix-update-script,
+  callPackage,
 
   # build time
   pkg-config,
@@ -20,6 +20,7 @@
   withTrain ? true,
   withHTTP ? true,
   withAlignment ? true,
+  withZh ? false,
   withFfplay ? false,
 }:
 
@@ -33,6 +34,8 @@ let
     sonicSupport = false;
     speechPlayerSupport = false;
   };
+
+  g2pwModel = callPackage ./g2pw-model { };
 in
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -64,6 +67,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Add --version/-V flag; remove once merged upstream.
     # https://github.com/OHF-Voice/piper1-gpl/pull/239
     ./add-version-flag.patch
+
+    # Add download flag to give extra non-voice modesl like g2pW
+    # https://github.com/OHF-Voice/piper1-gpl/pull/245
+    ./add-download-flag.patch
   ];
 
   build-system =
@@ -123,7 +130,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ lib.optionals withTrain finalAttrs.passthru.optional-dependencies.train
     ++ lib.optionals withHTTP finalAttrs.passthru.optional-dependencies.http
-    ++ lib.optionals withAlignment finalAttrs.passthru.optional-dependencies.alignment;
+    ++ lib.optionals withAlignment finalAttrs.passthru.optional-dependencies.alignment
+    ++ lib.optionals withZh finalAttrs.passthru.optional-dependencies.zh;
 
   makeWrapperArgs = lib.optionals withFfplay [
     "--prefix"
@@ -151,6 +159,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     alignment = with python3Packages; [
       onnx
     ];
+    zh = with python3Packages; [
+      g2pw
+      sentence-stream
+      unicode-rbnf
+      torch
+      requests
+    ];
   };
 
   doCheck = true;
@@ -190,10 +205,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
         withTrain = false;
         withHTTP = false;
         withAlignment = false;
+        withZh = true;
         withFfplay = true;
       };
     };
-    updateScript = nix-update-script { };
+
+    updateScript = [ ./update-piper-tts.sh ];
   };
 
   postFixup = ''
diff --git a/pkgs/by-name/pi/piper-tts/update-piper-tts.sh b/pkgs/by-name/pi/piper-tts/update-piper-tts.sh
new file mode 100755
index 000000000000..3d3b7bb9de8e
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/update-piper-tts.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix
+# shellcheck shell=bash
+#
+# `nix-update piper-tts -u` runs this. It:
+#   1. bumps piper-tts itself the normal way (fetchFromGitHub "vX.Y.Z"
+#      release tag + hash) by shelling back out to plain `nix-update`
+#      (no -u, so it does its regular generic version-bump instead of
+#      recursing into this script)
+#   2. bumps the g2pW model + bert-base-chinese tokenizer pins that
+#      live alongside it in g2pw-model/
+#
+# Deliberately does NOT `cd` the whole script into its own directory:
+# the inner `nix-update` call needs to run with the nixpkgs root as
+# cwd (its default `-f ./.` does `import <cwd>`, which needs
+# default.nix there — the package dir here only has package.nix).
+# Instead we derive the nixpkgs root from this script's own fixed
+# location and pass it explicitly via -f, and call the g2pw-model
+# script by absolute path.
+set -euo pipefail
+
+script_dir="$(cd "$(dirname "$0")" && pwd)"
+# pkgs/by-name/pi/piper-tts -> up 4 levels -> nixpkgs root
+nixpkgs_root="$(cd "$script_dir/../../../.." && pwd)"
+
+nix-update -f "$nixpkgs_root" "${UPDATE_NIX_ATTR_PATH:-piper-tts}"
+
+"$script_dir/g2pw-model/update-g2pw-model.sh"
