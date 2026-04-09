From: "Daniel" <62436912+frostplexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tidal: init at 2.41.3
Date: Thu, 09 Apr 2026 09:33:27 +0000
Message-ID: <508261.patch.bbade2db9442@nixpkgs.nixlore.dev>
In-Reply-To: <508261@nixpkgs.nixlore.dev>
References: <508261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508261/commits/bbade2db94423988ab7a235271d295fdb838ff05
X-GitHub-Login: frostplexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal/package.nix | 58 +++++++++++++++++++++++++
 pkgs/by-name/ti/tidal/update.sh   | 70 +++++++++++++++++++++++++++++++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/ti/tidal/package.nix
 create mode 100755 pkgs/by-name/ti/tidal/update.sh

diff --git a/pkgs/by-name/ti/tidal/package.nix b/pkgs/by-name/ti/tidal/package.nix
new file mode 100644
index 000000000000..2ada01e637fe
--- /dev/null
+++ b/pkgs/by-name/ti/tidal/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+}:
+let
+  updateScript = ./update.sh;
+in
+stdenv.mkDerivation {
+  pname = "tidal";
+  version = "2.41.3";
+
+  src =
+    if stdenv.hostPlatform.isAarch64 then
+      (fetchurl {
+        url = "https://web.archive.org/web/20260314112555/https://download.tidal.com/desktop/TIDAL.arm64.dmg";
+        hash = "sha256-18RjsLHhpUSAyITfwu3efokUbezE1b3GpFiafWHW/qo=";
+      })
+    else
+      (fetchurl {
+        url = "https://web.archive.org/web/20260314112436/https://download.tidal.com/desktop/TIDAL.x64.dmg";
+        hash = "sha256-5nUU8TOSph1v1C0+/KR/F5Y7m5TitbYH/ujsiZ/n6LU=";
+      });
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru = { inherit updateScript; };
+
+  meta = {
+    description = "Play music from the Tidal streaming service";
+    homepage = "https://tidal.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "tidal";
+    maintainers = with lib.maintainers; [
+      frostplexx
+    ];
+  };
+}
diff --git a/pkgs/by-name/ti/tidal/update.sh b/pkgs/by-name/ti/tidal/update.sh
new file mode 100755
index 000000000000..7810ec9c5faa
--- /dev/null
+++ b/pkgs/by-name/ti/tidal/update.sh
@@ -0,0 +1,70 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq git gnused gnugrep nix libplist undmg
+set -euo pipefail
+
+# executing this script without arguments will
+# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
+# - read the current spotify version from the current nix expression
+# - update the nix expression if the versions differ
+# - try to build the updated version, exit if that fails
+# - give instructions for upstreaming
+
+# Please test the update manually before pushing. There have been errors before
+# and because the service is proprietary and a paid account is necessary to do
+# anything with spotify automatic testing is not possible.
+
+# As an optional argument you can specify the snapcraft channel to update to.
+# Default is `stable` and only stable updates should be pushed to nixpkgs. For
+# testing you may specify `candidate` or `edge`.
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+
+update_macos() {
+  nix_file="$nixpkgs/pkgs/by-name/ti/tidal/package.nix"
+
+  tmp_dir=$(mktemp -d)
+  trap 'rm -rf "$tmp_dir"' EXIT
+
+  pushd $tmp_dir
+
+  x86_64_url="https://download.tidal.com/desktop/TIDAL.x64.dmg"
+  aarch64_url="https://download.tidal.com/desktop/TIDAL.arm64.dmg"
+
+  curl -OL "$aarch64_url"
+  undmg TIDAL.arm64.dmg
+  upstream_version=$(plistutil -i TIDAL.app/Contents/Info.plist -f json -o - | jq -r '.CFBundleShortVersionString')
+
+  popd
+
+  current_nix_version=$(
+    grep 'version\s*=' "$nix_file" |
+      sed -Ene 's/.*"(.*)".*/\1/p'
+  )
+
+  if [[ "$current_nix_version" != "$upstream_version" ]]; then
+    archive_url="https://web.archive.org/save"
+    archived_x86_64_url=$(curl -s -I -L -o /dev/null "$archive_url/$x86_64_url" -w '%{url_effective}')
+    archived_aarch64_url=$(curl -s -I -L -o /dev/null "$archive_url/$aarch64_url" -w '%{url_effective}')
+
+    aarch64_hash=$(nix-prefetch-url "$archived_aarch64_url" --type sha256 | xargs nix hash convert --hash-algo sha256 --to sri)
+    x86_64_hash=$(nix-prefetch-url "$archived_x86_64_url" --type sha256 | xargs nix hash convert --hash-algo sha256 --to sri)
+
+    sed --regexp-extended \
+      -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
+      -i "$nix_file"
+
+    # Update aarch64 (first fetchurl block) url and hash
+    sed -e '/isAarch64/,/})/{
+      s|url = ".*"|url = "'"${archived_aarch64_url}"'"|
+      s|hash = ".*"|hash = "'"${aarch64_hash}"'"|
+    }' -i "$nix_file"
+
+    # Update x86_64 (second fetchurl block) url and hash
+    sed -e '/else/,/})/{
+      s|url = ".*"|url = "'"${archived_x86_64_url}"'"|
+      s|hash = ".*"|hash = "'"${x86_64_hash}"'"|
+    }' -i "$nix_file"
+  fi
+}
+
+update_macos
