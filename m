From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] galene-stt: init at 0.4
Date: Thu, 05 Nov 2026 12:05:39 +0000
Message-ID: <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
In-Reply-To: <583596@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596/commits/b22b9de32691f600107d3b1f1eed00a0407da27b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-stt/package.nix | 56 ++++++++++++++++++++++++++
 pkgs/by-name/ga/galene-stt/update.sh   | 25 ++++++++++++
 pkgs/top-level/aliases.nix             |  1 -
 3 files changed, 81 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ga/galene-stt/package.nix
 create mode 100755 pkgs/by-name/ga/galene-stt/update.sh

diff --git a/pkgs/by-name/ga/galene-stt/package.nix b/pkgs/by-name/ga/galene-stt/package.nix
new file mode 100644
index 000000000000..8d351ebf4110
--- /dev/null
+++ b/pkgs/by-name/ga/galene-stt/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+
+  pkg-config,
+  libopus,
+  whisper-cpp,
+
+  nixosTests,
+  galene,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "galene-stt";
+  version = "0.4";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jech";
+    repo = "galene-stt";
+    tag = "galene-stt-${finalAttrs.version}";
+    hash = "sha256-JJp29QW3Tb6/sZRSFjXcCaQ0MbPhjGUjuYg0+qK/YKo=";
+  };
+
+  vendorHash = "sha256-AY1nAN1bxk+sjub/NOjpARmR95jq1AvRPIsmm+vJlhI=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libopus
+    whisper-cpp
+  ];
+
+  ldflags = [ "-s" ];
+
+  passthru = {
+    # This model is licensed mit: https://github.com/openai/whisper#license
+    testModel = fetchurl {
+      url = "https://huggingface.co/ggerganov/whisper.cpp/resolve/5359861c739e955e79d9a303bcbc70fb988958b1/ggml-tiny.en.bin";
+      hash = "sha256-kh5M+Ghv3Zk9zQgaXaW2w2W/3hFi5ysI11rHUomSCx8=";
+    };
+    tests = nixosTests.galene;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Speech-to-text support for Galene";
+    homepage = "https://github.com/jech/galene-stt";
+    changelog = "https://github.com/jech/galene-stt/blob/${finalAttrs.src.rev}/CHANGES";
+    license = lib.licenses.mit;
+    inherit (galene.meta) maintainers teams;
+    mainProgram = "galene-stt";
+  };
+})
diff --git a/pkgs/by-name/ga/galene-stt/update.sh b/pkgs/by-name/ga/galene-stt/update.sh
new file mode 100755
index 000000000000..149ef4d9f756
--- /dev/null
+++ b/pkgs/by-name/ga/galene-stt/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
+
+set -euo pipefail
+
+attr="${UPDATE_NIX_ATTR_PATH:-galene-stt}"
+
+nix-update "$attr" "$@"
+
+old_url="$(nix eval --raw -f . "$attr.passthru.testModel.url")"
+new_rev="$(curl -sSf https://huggingface.co/api/models/ggerganov/whisper.cpp | jq -r .sha)"
+new_url="https://huggingface.co/ggerganov/whisper.cpp/resolve/$new_rev/ggml-tiny.en.bin"
+
+if [[ "$old_url" == "$new_url" ]]; then
+    echo "$attr: test model is already up to date ($new_rev)."
+    exit 0
+fi
+
+echo "$attr: updating test model to $new_rev..."
+version="$(nix eval --raw -f . "$attr.version")"
+new_hash="$(nix store prefetch-file --json "$new_url" | jq -r .hash)"
+
+update-source-version "$attr" "$version" "$new_hash" "$new_url" \
+    --source-key=passthru.testModel \
+    --ignore-same-version
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 626440a38a7e..caa5d8f08f8c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1011,7 +1011,6 @@ mapAliases {
   fx_cast_bridge = throw "'fx_cast_bridge' has been renamed to/replaced by 'fx-cast-bridge'"; # Converted to throw 2025-10-27
   fzf-zsh = throw "'fzf-zsh' has been removed because it was superseded by its builtin equivalent and archived upstream."; # Added 2026-01-17
   g4music = throw "'g4music' has been renamed to/replaced by 'gapless'"; # Converted to throw 2025-10-27
-  galene-stt = throw "'galene-stt' has been removed as it is unmaintained and broken"; # Added 2026-01-27
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   gamehub = throw "'gamehub' has been removed as it was archived upstream and depended on webkitgtk 4.0"; # Added 2026-06-07
   gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
