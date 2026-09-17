From: "Konakonai" <215785833+Konakonai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains-maple-mono: init at 1.2304.79
Date: Thu, 17 Sep 2026 17:23:10 +0000
Message-ID: <564293.patch.1f7178d1659f@nixpkgs.nixlore.dev>
In-Reply-To: <564293@nixpkgs.nixlore.dev>
References: <564293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564293/commits/1f7178d1659f94eda969c2a46898f524933b8564
X-GitHub-Login: Konakonai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JetBrains Mono fused with the CJK glyphs of Maple Mono. The upstream
release matrix (Nerd Font, narrow CJK, no ligatures, hinted) is exposed
through override arguments; all sixteen variant hashes live in
hashes.json so the update script can refresh them in place, since
upstream replaces release assets under an unchanged tag.

Assisted-by: Claude Code (Claude Opus 5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../je/jetbrains-maple-mono/hashes.json       | 18 +++++
 .../je/jetbrains-maple-mono/package.nix       | 66 +++++++++++++++++++
 .../by-name/je/jetbrains-maple-mono/update.sh | 29 ++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/je/jetbrains-maple-mono/hashes.json
 create mode 100644 pkgs/by-name/je/jetbrains-maple-mono/package.nix
 create mode 100755 pkgs/by-name/je/jetbrains-maple-mono/update.sh

diff --git a/pkgs/by-name/je/jetbrains-maple-mono/hashes.json b/pkgs/by-name/je/jetbrains-maple-mono/hashes.json
new file mode 100644
index 000000000000..0336442ca2bf
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-maple-mono/hashes.json
@@ -0,0 +1,18 @@
+{
+  "NF-NR-NL-HT": "sha256-Vkd5mL9mScopgHeJYKTlnnoihckoS17ILrHeJ54L6yA=",
+  "NF-NR-NL-XX": "sha256-5duiNhgz+4HCEn9+NsSCaVWcVUyaH7Hl9U2Q9XfwfEI=",
+  "NF-NR-XX-HT": "sha256-Tc0ppoAvMREEko1frgCM09K8jCf+lF1q8YvYKaQqQF0=",
+  "NF-NR-XX-XX": "sha256-CsWFGbCMDCuDXGgcEzQPiEwPWmwtK3IIjvXGLlGIarQ=",
+  "NF-XX-NL-HT": "sha256-p+1dlC09MoKhC/LeokJDkqzZuPZs3aR195bnV+oD9YY=",
+  "NF-XX-NL-XX": "sha256-9SniB8AF1RYxv4RujuiZ7/bDaLcHRZoX3VdG3ybSw1g=",
+  "NF-XX-XX-HT": "sha256-+FilYFEpVqW2RuRaSgYUGqqgeA6dS7qZS+OCXQ83Svw=",
+  "NF-XX-XX-XX": "sha256-On7V5Q9oMdwUFKStlrHgPBPLxnyjK8G7fp2QxWuQM1g=",
+  "XX-NR-NL-HT": "sha256-Nv4l/w0647TSw8v2w2a99JqFxD6KPP3tGOw0QvcFJus=",
+  "XX-NR-NL-XX": "sha256-xv+UMNmQ0qnYdnS96WxYa2xPnPuVAg0h1/7Xj0/m4ow=",
+  "XX-NR-XX-HT": "sha256-APUqa9KBf2Myb6HG2O4EZvKKqm2y+QB4rDtcOFzMuVg=",
+  "XX-NR-XX-XX": "sha256-kGudoJzdf4bqC0J25mrnnf54hqlu9ZWO72tfnZa7tik=",
+  "XX-XX-NL-HT": "sha256-/Ya/DiNEFJf8bQ18oDBaOWBJtK0R9+a5uD5ySRnugGE=",
+  "XX-XX-NL-XX": "sha256-ygwfJnTcPKvgwZfZWF1wMDfU5yfOKiSDdAIwpFnvrBY=",
+  "XX-XX-XX-HT": "sha256-J0wbty9flOAI2cmywNHEIg7A86KpCRq289HhF4KDq/8=",
+  "XX-XX-XX-XX": "sha256-GZjPcEe+lUx4FRDVplHp1X+tsu4Avr2AoHGdSeqlBRM="
+}
diff --git a/pkgs/by-name/je/jetbrains-maple-mono/package.nix b/pkgs/by-name/je/jetbrains-maple-mono/package.nix
new file mode 100644
index 000000000000..614420d28441
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-maple-mono/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+  # Variant selection, mirroring the upstream release matrix
+  # JetBrainsMapleMono-[NF/XX]-[NR/XX]-[NL/XX]-[HT/XX].zip
+  nerdFont ? false, # bundle Nerd Font icon glyphs
+  cnNarrow ? false, # narrower CJK glyphs; gives up 2:1 CJK/Latin alignment
+  ligatures ? true, # false selects the no-ligature build
+  hinted ? false, # TrueType hinting for low-DPI rendering
+}:
+
+let
+  flag = enabled: code: if enabled then code else "XX";
+  variant = lib.concatStringsSep "-" [
+    (flag nerdFont "NF")
+    (flag cnNarrow "NR")
+    (flag (!ligatures) "NL")
+    (flag hinted "HT")
+  ];
+  hashes = lib.importJSON ./hashes.json;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jetbrains-maple-mono";
+  version = "1.2304.79";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Upstream regenerates the release assets in place when its fusion pipeline
+  # changes, so the hashes can go stale without a new tag. The update script
+  # refreshes hashes.json even when the version is unchanged.
+  src = fetchurl {
+    url = "https://github.com/SpaceTimee/Fusion-JetBrainsMapleMono/releases/download/${finalAttrs.version}/JetBrainsMapleMono-${variant}.zip";
+    hash = hashes.${variant};
+  };
+
+  # The archive has no top-level directory.
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  passthru = {
+    inherit variant;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "JetBrains Mono with CJK glyphs from Maple Mono (${variant})";
+    longDescription = ''
+      A monospace font that fuses JetBrains Mono with the Chinese and Japanese
+      glyphs of Maple Mono, keeping 2:1 CJK/Latin width alignment. Nerd Font
+      glyphs, narrow CJK spacing, ligature-free and hinted builds are selected
+      through the `nerdFont`, `cnNarrow`, `ligatures` and `hinted` arguments.
+    '';
+    homepage = "https://github.com/SpaceTimee/Fusion-JetBrainsMapleMono";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ konakonai ];
+  };
+})
diff --git a/pkgs/by-name/je/jetbrains-maple-mono/update.sh b/pkgs/by-name/je/jetbrains-maple-mono/update.sh
new file mode 100755
index 000000000000..84b45a00e94f
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-maple-mono/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+# Refreshes the version and every variant hash. Hashes are refreshed even when
+# the tag is unchanged because upstream replaces release assets in place.
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+repo="SpaceTimee/Fusion-JetBrainsMapleMono"
+version="$(curl -fsSL "https://api.github.com/repos/${repo}/releases/latest" | jq -r .tag_name)"
+
+sed -i "s/^  version = \".*\";/  version = \"${version}\";/" package.nix
+
+hashes="{}"
+for nf in NF XX; do
+  for nr in NR XX; do
+    for nl in NL XX; do
+      for ht in HT XX; do
+        variant="${nf}-${nr}-${nl}-${ht}"
+        url="https://github.com/${repo}/releases/download/${version}/JetBrainsMapleMono-${variant}.zip"
+        hash="$(nix-prefetch-url --type sha256 "${url}" | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256)"
+        hashes="$(jq --arg k "${variant}" --arg v "${hash}" '. + {($k): $v}' <<< "${hashes}")"
+      done
+    done
+  done
+done
+
+jq --sort-keys . <<< "${hashes}" > hashes.json
