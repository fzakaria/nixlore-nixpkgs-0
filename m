From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-connect: init at 1.8.4
Date: Sun, 01 Nov 2026 04:54:25 +0000
Message-ID: <581651.patch.f46c8e2517d8@nixpkgs.nixlore.dev>
In-Reply-To: <581651@nixpkgs.nixlore.dev>
References: <581651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581651/commits/f46c8e2517d8c389d6fca3a6d253ec15d99e3f55
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GLM 5.3 Flash)
---
 .../by-name/_1/_1password-connect/hashes.json |  17 +++
 .../by-name/_1/_1password-connect/package.nix | 133 ++++++++++++++++++
 pkgs/by-name/_1/_1password-connect/update.sh  |  57 ++++++++
 3 files changed, 207 insertions(+)
 create mode 100644 pkgs/by-name/_1/_1password-connect/hashes.json
 create mode 100644 pkgs/by-name/_1/_1password-connect/package.nix
 create mode 100755 pkgs/by-name/_1/_1password-connect/update.sh

diff --git a/pkgs/by-name/_1/_1password-connect/hashes.json b/pkgs/by-name/_1/_1password-connect/hashes.json
new file mode 100644
index 000000000000..2e5d5c42f8c4
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-connect/hashes.json
@@ -0,0 +1,17 @@
+{
+  "version": "1.8.4",
+  "connect-api": {
+    "digest": "sha256:0f74924c55c9156b8116f59f485223b2c2d30a5148d362562aa27838159bdffa",
+    "hashes": {
+      "amd64": "sha256-fpQX8dH6aPH9WYd1sOb9aNx0+dt/uCeJpIH8sOPwpiE=",
+      "arm64": "sha256-E9fqsZAkmWcb3rX0GrsdnxKfiW6vCVYFzmMRRZSXoaA="
+    }
+  },
+  "connect-sync": {
+    "digest": "sha256:ca34850f2a20ca302e688a9347cdb696f29ce3bfc011d2554eff338e315c9089",
+    "hashes": {
+      "amd64": "sha256-4AFkNv5TDCS1GtDMMOD024hV7KCYIhmkt4QuLxw5Zs0=",
+      "arm64": "sha256-fK+zDPlxqFZHBf4mImGt9DYjBzgx8S+GAKmP0/IOvoo="
+    }
+  }
+}
diff --git a/pkgs/by-name/_1/_1password-connect/package.nix b/pkgs/by-name/_1/_1password-connect/package.nix
new file mode 100644
index 000000000000..73174f8edf49
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-connect/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenvNoCC,
+  dockerTools,
+  autoPatchelfHook,
+  jq,
+  libarchive,
+  testers,
+}:
+let
+  hashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+  version = hashes.version;
+  arch =
+    if stdenvNoCC.hostPlatform.isx86_64 then
+      "amd64"
+    else if stdenvNoCC.hostPlatform.isAarch64 then
+      "arm64"
+    else
+      throw "Unsupported architecture";
+
+  # upstream is only distributed via docker images
+  # both images are updated in parallel
+  pullConnectImage =
+    image:
+    dockerTools.pullImage {
+      imageName = "1password/${image}";
+      finalImageTag = version;
+      inherit arch;
+      imageDigest = hashes.${image}.digest;
+      hash = hashes.${image}.hashes.${arch};
+    };
+
+  apiImage = pullConnectImage "connect-api";
+  syncImage = pullConnectImage "connect-sync";
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "1password-connect";
+  inherit version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    jq
+    libarchive
+  ];
+
+  apiImageSrc = apiImage;
+  syncImageSrc = syncImage;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    extract_binary() {
+      local image_tar="$1"
+      local binary="$2"
+      local layer member bestLayer bestMember
+      bestLayer=""
+      bestMember=""
+
+      rm -rf load stage
+      mkdir -p load stage
+      (
+        cd load
+        bsdtar -xf "$image_tar"
+
+        # extract the layer files
+        layers="$(jq -r --arg tag "1password/$binary:$version" '
+          map(select(.RepoTags and (.RepoTags | any(endswith($tag)))))
+          | .[0].Layers
+          | .[]
+        ' manifest.json)"
+
+        # find the latest layer that contains the binary
+        for layer in $layers; do
+          member="$(bsdtar -tf "$layer" 2>/dev/null | grep -m1 -E "(^|/)usr/bin/$binary\$" || true)"
+          if test -n "$member"; then
+            bestLayer="$layer"
+            bestMember="$member"
+          fi
+        done
+
+        if test -z "$bestLayer"; then
+          echo "fatal: usr/bin/$binary not found in any layer" >&2
+          exit 1
+        fi
+
+        bsdtar --no-same-owner -C ../stage -xf "$bestLayer" "$bestMember"
+      )
+
+      mkdir -p "$out/bin"
+      install -m 0755 "stage/usr/bin/$binary" "$out/bin/$binary"
+    }
+
+    extract_binary "$apiImageSrc" connect-api
+    extract_binary "$syncImageSrc" connect-sync
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+
+    tests = {
+      connect-api = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "connect-api --version";
+      };
+      connect-sync = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "connect-sync --version";
+      };
+    };
+  };
+
+  meta = {
+    description = "1Password Connect server";
+    homepage = "https://www.1password.dev/connect";
+    changelog = "https://github.com/1Password/connect/blob/main/CHANGELOG.md";
+    # no license file upstream
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ xelacodes ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/_1/_1password-connect/update.sh b/pkgs/by-name/_1/_1password-connect/update.sh
new file mode 100755
index 000000000000..899b6c5375e7
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-connect/update.sh
@@ -0,0 +1,57 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch-docker
+
+set -euo pipefail
+
+hashesFile="$(dirname "$(readlink -f "$0")")/hashes.json"
+
+# grab latest version tag from docker releases
+# new versions are released in parallel so we only need to fetch one
+newVersion="$(curl -fsS 'https://hub.docker.com/v2/repositories/1password/connect-api/tags/?page_size=10' |
+  jq -r '.results[].name' |
+  grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' |
+  sort -rV | head -n1)"
+echo "updating 1password-connect to tag $newVersion"
+
+tmpdir="$(mktemp -d)"
+trap 'rm -rf "$tmpdir"' EXIT
+
+for image in connect-api connect-sync; do
+  declare -A digests hashes
+  for arch in amd64 arm64; do
+    pin="$(nix-prefetch-docker \
+      --image-name "1password/$image" \
+      --image-tag "$newVersion" \
+      --final-image-tag "$newVersion" \
+      --arch "$arch" \
+      --json)"
+    digests[$arch]="$(jq -r '.imageDigest' <<<"$pin")"
+    hashes[$arch]="$(jq -r '.hash' <<<"$pin")"
+    echo "$image/$arch: ${digests[$arch]} ${hashes[$arch]}"
+  done
+
+  # the digest for both arches of the same image should be the same
+  if test "${digests[amd64]}" != "${digests[arm64]}"; then
+    echo "fatal: digests for $image differ between architectures" >&2
+    exit 1
+  fi
+
+  jq -n \
+    --arg image "$image" \
+    --arg digest "${digests[amd64]}" \
+    --arg amd64Hash "${hashes[amd64]}" \
+    --arg arm64Hash "${hashes[arm64]}" \
+    '{
+      ($image): {
+        digest: $digest,
+        hashes: {
+          amd64: $amd64Hash,
+          arm64: $arm64Hash
+        }
+      }
+    }' > "$tmpdir/$image.json"
+done
+
+jq -s --arg version "$newVersion" '{ version: $version } + add' "$tmpdir"/*.json > "$hashesFile.tmp"
+mv -f "$hashesFile.tmp" "$hashesFile"
+echo "hashes.json updated to 1password-connect $newVersion"
