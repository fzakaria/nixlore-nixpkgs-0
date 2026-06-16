From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli: workaround the embedded bun
Date: Tue, 16 Jun 2026 20:16:04 +0000
Message-ID: <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
In-Reply-To: <532447@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447/commits/a38a26b43e64d64b464d1ee3ece470bb43bb18f5
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #516857

Assisted-by: Kiro CLI (claude-opus-4.8)
---
 pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh  | 29 ++++++
 pkgs/by-name/ki/kiro-cli/package.nix          | 89 +++++++++++++++++-
 pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py | 91 +++++++++++++++++++
 3 files changed, 206 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
 create mode 100644 pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py

diff --git a/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh b/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
new file mode 100644
index 000000000000..7afe4a179e92
--- /dev/null
+++ b/pkgs/by-name/ki/kiro-cli/kiro-cli-wrapper.sh
@@ -0,0 +1,29 @@
+#!@shell@
+# Pre-populate the kiro-cli data dir with assets pinned by this package so
+# kiro-cli-chat skips its built-in extraction on every run. The embedded
+# bun is a glibc-linked binary that fails on NixOS (issue #516857); we
+# redirect to nixpkgs bun via a symlink the runtime accepts because we
+# also drop in the bun.sha256 the runtime expects.
+set -e
+
+# Skip data-dir setup if we have no usable HOME (e.g. version-check / --help).
+# kiro-cli-chat only needs the assets when actually entering the TUI.
+if [ -n "${KIRO_DATA_DIR:-}" ]; then
+    dataDir="$KIRO_DATA_DIR"
+elif [ -n "${XDG_DATA_HOME:-}" ]; then
+    dataDir="$XDG_DATA_HOME/kiro-cli"
+elif [ -n "${HOME:-}" ]; then
+    dataDir="$HOME/.local/share/kiro-cli"
+else
+    dataDir=
+fi
+
+if [ -n "$dataDir" ]; then
+    @coreutils@/bin/mkdir -p "$dataDir"
+    @coreutils@/bin/ln -sfn "@bun@"           "$dataDir/bun"
+    @coreutils@/bin/ln -sfn "@share@/tui.js"  "$dataDir/tui.js"
+    @coreutils@/bin/install -m 0644 "@share@/bun.sha256"    "$dataDir/bun.sha256"
+    @coreutils@/bin/install -m 0644 "@share@/tui.js.sha256" "$dataDir/tui.js.sha256"
+fi
+
+exec "@libexec@" "$@"
diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
index 0320155310d5..3adf4a95acfb 100644
--- a/pkgs/by-name/ki/kiro-cli/package.nix
+++ b/pkgs/by-name/ki/kiro-cli/package.nix
@@ -7,6 +7,10 @@
   versionCheckHook,
   xz,
   bzip2,
+  bun,
+  coreutils,
+  python3,
+  runtimeShell,
 }:
 
 let
@@ -44,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       autoPatchelfHook
+      python3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       undmg
@@ -65,9 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 bin/kiro-cli -t $out/bin
-    install -Dm755 bin/kiro-cli-chat $out/bin/kiro-cli-chat
-    install -Dm755 bin/kiro-cli-term $out/bin/kiro-cli-term
+    install -Dm755 bin/kiro-cli      $out/libexec/kiro-cli/kiro-cli
+    install -Dm755 bin/kiro-cli-chat $out/libexec/kiro-cli/kiro-cli-chat
+    install -Dm755 bin/kiro-cli-term $out/libexec/kiro-cli/kiro-cli-term
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin $out/Applications
@@ -83,6 +88,84 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # On Linux, kiro-cli-chat embeds a generic-Linux-glibc bun (101 MiB) and a
+  # tui.js bundle. On first --tui run it self-extracts those to
+  # ~/.local/share/kiro-cli/ and exec()s the extracted bun, which fails on
+  # NixOS because the dynamic loader path /lib64/ld-linux-x86-64.so.2 doesn't
+  # exist (issue #516857). To fix this without an FHS env we:
+  #
+  #   1. Run the (autopatchelf'd) kiro-cli-chat once at build time to extract
+  #      the embedded assets.
+  #   2. Stash bun.sha256, tui.js, and tui.js.sha256 under $out/share/kiro-cli/
+  #      and discard the extracted bun.
+  #   3. Zero out the embedded bun bytes inside kiro-cli-chat in-place. The
+  #      extraction-skip check only compares the on-disk bun.sha256 file to
+  #      the embedded hash; the bun bytes themselves are never re-read once
+  #      we pre-populate the data dir, so zeroing them is safe and lets the
+  #      Nix store binary cache compress that 101 MiB region to almost nothing.
+  #   4. Wrap kiro-cli, kiro-cli-chat, and kiro-cli-term so each invocation
+  #      pre-populates the user's ~/.local/share/kiro-cli/ with a symlink to
+  #      ${bun}/bin/bun and the build-time bun.sha256/tui.js/tui.js.sha256.
+  #      kiro-cli-chat then sees its assets are up-to-date, skips extraction,
+  #      and exec()s the nixpkgs bun.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # autoPatchelfHook normally runs at the end of fixupPhase, after our
+    # postFixup. We need the binaries patched first so we can execute
+    # kiro-cli-chat to trigger asset extraction. Run it explicitly here.
+    autoPatchelfPostFixup
+
+    extractDir=$(mktemp -d)
+    mkdir -p "$extractDir/.local/share/kiro-cli"
+
+    # kiro-cli-chat opens an interactive TUI and waits for input. Closing
+    # stdin and using a short timeout lets it run far enough to extract the
+    # embedded assets before we kill it.
+    HOME="$extractDir" \
+    XDG_DATA_HOME="$extractDir/.local/share" \
+    KIRO_DISABLE_TELEMETRY=1 \
+    KIRO_NO_AUTO_UPDATE=1 \
+    KIRO_DISABLE_TRUECOLOR=1 \
+    KIRO_API_KEY=nixpkgs-build-extract-only \
+      timeout --preserve-status --signal=TERM 30s \
+        $out/libexec/kiro-cli/kiro-cli-chat chat --tui --agent-engine=v2 \
+        < /dev/null > "$extractDir/extract.log" 2>&1 \
+      || true
+
+    for f in bun bun.sha256 tui.js tui.js.sha256; do
+      if [[ ! -s "$extractDir/.local/share/kiro-cli/$f" ]]; then
+        echo "kiro-cli build-time extraction did not produce $f" >&2
+        ls -la "$extractDir/.local/share/kiro-cli/" >&2
+        echo "--- extraction log: ---" >&2
+        cat "$extractDir/extract.log" >&2 || true
+        echo "--- end log ---" >&2
+        exit 1
+      fi
+    done
+
+    install -d $out/share/kiro-cli
+    install -m 0644 "$extractDir/.local/share/kiro-cli/bun.sha256"    $out/share/kiro-cli/bun.sha256
+    install -m 0644 "$extractDir/.local/share/kiro-cli/tui.js"        $out/share/kiro-cli/tui.js
+    install -m 0644 "$extractDir/.local/share/kiro-cli/tui.js.sha256" $out/share/kiro-cli/tui.js.sha256
+
+    python3 ${./zero-embedded-bun.py} \
+      $out/libexec/kiro-cli/kiro-cli-chat \
+      "$extractDir/.local/share/kiro-cli/bun" \
+      "$extractDir/.local/share/kiro-cli/bun.sha256"
+
+    rm -rf "$extractDir"
+
+    mkdir -p $out/bin
+    for binname in kiro-cli kiro-cli-chat kiro-cli-term; do
+      substitute ${./kiro-cli-wrapper.sh} $out/bin/$binname \
+        --subst-var-by shell ${runtimeShell} \
+        --subst-var-by coreutils ${coreutils} \
+        --subst-var-by bun ${lib.getExe bun} \
+        --subst-var-by share $out/share/kiro-cli \
+        --subst-var-by libexec $out/libexec/kiro-cli/$binname
+      chmod 0755 $out/bin/$binname
+    done
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py b/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py
new file mode 100644
index 000000000000..8646cd8fea43
--- /dev/null
+++ b/pkgs/by-name/ki/kiro-cli/zero-embedded-bun.py
@@ -0,0 +1,91 @@
+#!/usr/bin/env python3
+"""
+Zero out the embedded bun ELF inside kiro-cli-chat in-place.
+
+kiro-cli-chat embeds:
+  [...]
+  [bun ELF bytes]                (binary data, 100MB+)
+  [bun.sha256 hex string]        (64 ASCII chars, the expected hash)
+  [tui.js bytes]
+  [tui.js.sha256 hex string]
+  [...]
+
+The runtime extraction logic verifies the on-disk bun.sha256 against the
+embedded hash, but does NOT verify the bun bytes themselves. Combined with
+a wrapper that pre-creates ~/.local/share/kiro-cli/bun -> ${bun}/bin/bun
+and writes the embedded bun.sha256, the embedded bun bytes are never
+extracted to disk and are dead weight inside kiro-cli-chat. We zero them
+out so they compress to nothing in the binary cache.
+
+Usage:
+  zero-embedded-bun.py <kiro-cli-chat> <extracted_bun> <bun.sha256_file>
+
+The bun.sha256 string is unique inside kiro-cli-chat, so we use it as a
+locator: bun_end = position of sha string, bun_start = bun_end - bun_size.
+"""
+import sys
+
+
+def main() -> int:
+    if len(sys.argv) != 4:
+        sys.stderr.write(
+            f"usage: {sys.argv[0]} <chat_binary> <extracted_bun> <bun_sha_file>\n"
+        )
+        return 2
+
+    chat_path, bun_path, sha_path = sys.argv[1:4]
+
+    with open(bun_path, "rb") as f:
+        bun_bytes = f.read()
+    with open(sha_path, "rb") as f:
+        sha_str = f.read().rstrip(b"\n")
+
+    if len(sha_str) != 64 or not all(c in b"0123456789abcdef" for c in sha_str):
+        sys.stderr.write(f"unexpected sha format: {sha_str!r}\n")
+        return 1
+
+    with open(chat_path, "rb") as f:
+        data = f.read()
+
+    positions = []
+    pos = -1
+    while True:
+        pos = data.find(sha_str, pos + 1)
+        if pos < 0:
+            break
+        positions.append(pos)
+    if len(positions) != 1:
+        sys.stderr.write(
+            f"expected exactly one occurrence of {sha_str.decode()} "
+            f"in {chat_path}, found {len(positions)}: "
+            f"{[hex(p) for p in positions]}\n"
+        )
+        return 1
+
+    sha_pos = positions[0]
+    bun_start = sha_pos - len(bun_bytes)
+    if bun_start < 0:
+        sys.stderr.write(
+            f"computed bun_start {bun_start:#x} is negative\n"
+        )
+        return 1
+
+    actual = data[bun_start:sha_pos]
+    if actual != bun_bytes:
+        sys.stderr.write(
+            f"bytes at offset {bun_start:#x} do not match extracted bun\n"
+        )
+        return 1
+
+    sys.stdout.write(
+        f"zeroing {len(bun_bytes):,} bytes of embedded bun "
+        f"at offset {bun_start:#x} in {chat_path}\n"
+    )
+    with open(chat_path, "r+b") as f:
+        f.seek(bun_start)
+        f.write(b"\x00" * len(bun_bytes))
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
