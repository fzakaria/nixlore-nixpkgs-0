From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] arch-cloud-image: init at 20261101.620452
Date: Mon, 16 Nov 2026 22:13:39 +0000
Message-ID: <589203.patch.f5f6b29e4896@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203/commits/f5f6b29e48965a184884b80887077b67840a72d1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arch-cloud-image/package.nix | 63 +++++++++++++++++++
 pkgs/by-name/ar/arch-cloud-image/update.sh   | 66 ++++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/ar/arch-cloud-image/package.nix
 create mode 100755 pkgs/by-name/ar/arch-cloud-image/update.sh

diff --git a/pkgs/by-name/ar/arch-cloud-image/package.nix b/pkgs/by-name/ar/arch-cloud-image/package.nix
new file mode 100644
index 000000000000..1a04421389f7
--- /dev/null
+++ b/pkgs/by-name/ar/arch-cloud-image/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  # `basic` flavor is largely enough for the test system.
+  # `cloudimg` exist too.
+  variant ? "basic",
+  # Arch uses rolling-release snapshot timestamps rather than version numbers.
+  release ? "20261101.620452",
+  arch ? stdenvNoCC.hostPlatform.qemuArch,
+  archHashes ? {
+    x86_64 = "sha256-vFLk3HnNVbVa4tHBGbH/5h6T9VReqADVGDoEZo3h6WI=";
+  },
+}:
+
+let
+  dirName = "v${release}";
+  fileName = "Arch-Linux-${arch}-${variant}-${release}.qcow2";
+
+  src = fetchurl {
+    name = fileName;
+    url = "https://geo.mirror.pkgbuild.com/images/${dirName}/${fileName}";
+    hash =
+      archHashes.${arch}
+        or (throw "arch-cloud-image: no hash pinned for ${arch}, add it to `archHashes`");
+  };
+in
+stdenvNoCC.mkDerivation {
+  name = "arch-${variant}-${arch}.qcow2";
+
+  inherit src;
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontFixup = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    ln -s "$src" "$out"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Arch Linux ${variant} cloud image for ${arch}";
+    longDescription = ''
+      A stock Arch Linux cloud image, unmodified.
+
+      This is used for the non-NixOS VM runner as it
+      fulfills all the conditions w.r.t. systemd.
+    '';
+    homepage = "https://gitlab.archlinux.org/archlinux/arch-boxes";
+    license = lib.licenses.free;
+    maintainers = [ lib.maintainers.raitobezarius ];
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    # Never build this on Hydra.
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/by-name/ar/arch-cloud-image/update.sh b/pkgs/by-name/ar/arch-cloud-image/update.sh
new file mode 100755
index 000000000000..ac0f88a38e9f
--- /dev/null
+++ b/pkgs/by-name/ar/arch-cloud-image/update.sh
@@ -0,0 +1,66 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p coreutils curl gnused lix
+
+# Update arch-cloud-image to the newest Arch snapshot.
+
+set -euo pipefail
+
+readonly package=arch-cloud-image
+readonly expression="pkgs/by-name/ar/$package/package.nix"
+readonly mirror=https://geo.mirror.pkgbuild.com/images
+
+currentVersion="$(
+    sed -n 's/^ *release ? "\([^"]*\)",/\1/p' "$expression"
+)"
+
+if [[ -z "$currentVersion" ]]; then
+    echo "error: could not read the current release from $expression" >&2
+    exit 1
+fi
+
+latestVersion="$(
+    curl --silent --show-error --fail --location "$mirror/" \
+        | sed -n 's|.*"\(v[0-9][0-9.]*\)/".*|\1|p' \
+        | sort --version-sort \
+        | tail --lines=1 \
+        | sed 's/^v//'
+)"
+
+if [[ -z "$latestVersion" ]]; then
+    echo "error: could not determine the newest snapshot from $mirror/" >&2
+    exit 1
+fi
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "$package is already up to date: $currentVersion"
+    exit 0
+fi
+
+echo "updating $package: $currentVersion -> $latestVersion"
+
+architectures="$(
+    sed -n '/archHashes ? {/,/}/p' "$expression" \
+        | sed -n 's/^ *\([a-zA-Z0-9_]*\) = "sha256-.*/\1/p'
+)"
+
+if [[ -z "$architectures" ]]; then
+    echo "error: no pinned architectures found in $expression" >&2
+    exit 1
+fi
+
+sed --in-place "s|release ? \"[^\"]*\"|release ? \"$latestVersion\"|" "$expression"
+
+for arch in $architectures; do
+    url="$mirror/v$latestVersion/Arch-Linux-$arch-basic-$latestVersion.qcow2"
+    echo "hashing $arch: $url"
+    storePath="$(nix-prefetch-url --type sha256 --print-path "$url" | tail --lines=1)"
+    hash="$(nix --extra-experimental-features nix-command hash file \
+        --sri --type sha256 "$storePath")"
+    sed --in-place "s|^ *$arch = \"sha256-[^\"]*\";|    $arch = \"$hash\";|" "$expression"
+done
+
+echo
+echo "updated to $latestVersion. Verify with:"
+echo
+echo "    nix-build -A $package"
+echo "    nix-build -A tests.testers.runImageTest-arch"
