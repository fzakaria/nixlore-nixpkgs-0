From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-server: init at 2.75.0
Date: Sun, 27 Sep 2026 13:32:54 +0000
Message-ID: <567499.patch.00614ea89dfe@nixpkgs.nixlore.dev>
In-Reply-To: <567499@nixpkgs.nixlore.dev>
References: <567499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567499/commits/00614ea89dfed9d649f9a5c8a3a6de0eafc34dd0
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-server/package.nix | 91 +++++++++++++++++++++
 pkgs/by-name/ze/zennotes-server/update.sh   | 23 ++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ze/zennotes-server/package.nix
 create mode 100755 pkgs/by-name/ze/zennotes-server/update.sh

diff --git a/pkgs/by-name/ze/zennotes-server/package.nix b/pkgs/by-name/ze/zennotes-server/package.nix
new file mode 100644
index 000000000000..4336bbbbbbc9
--- /dev/null
+++ b/pkgs/by-name/ze/zennotes-server/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  fetchurl,
+  buildGoModule,
+  fetchFromGitHub,
+
+  # Tests
+  curl,
+  jq,
+  runCommand,
+
+  webUI ? true,
+}:
+let
+  version = "2.75.0";
+
+  src = fetchFromGitHub {
+    owner = "ZenNotes";
+    repo = "znserver";
+    tag = "v${version}";
+    hash = "sha256-3RvUALj1wGRNTfpW9Z/CHJv3zj0yqNaG/IRTp1vl6FU=";
+  };
+
+  # Download archive with webui
+  webArchive = fetchurl {
+    url = "https://github.com/ZenNotes/zennotes/releases/download/web-2.75.0-web.h601ed1d04a616d4e/zennotes-self-hosted-web-2.75.0-web.h601ed1d04a616d4e.tgz";
+    hash = "sha256-XI92Inm6oa0F6wAb1GPDS2q9sah7bSDNTjfy3te9vXk=";
+  };
+
+in
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  inherit version src;
+  pname = "zennotes-server";
+
+  subPackages = [ "cmd/zennotes-server" ];
+
+  vendorHash = "sha256-ZdOHC2JldvnKSDUFnBUJrKD4F1IWfvYJBksgeDnU9cw=";
+
+  postConfigure = lib.optionalString webUI ''
+    go run ./cmd/prepare-web \
+    -manifest ${src}/web-artifact/manifest.json \
+    -archive ${webArchive} -output web/dist
+
+    go test -tags=embed_web ./web
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  tags = lib.optionals webUI [ "embed_web" ];
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.startup-check =
+      runCommand "startup-check"
+        {
+          nativeBuildInputs = [
+            curl
+            jq
+          ];
+        }
+        ''
+          set -euo pipefail
+
+          export ZENNOTES_VAULT_PATH=/tmp/ZenNotesVault
+          ${finalAttrs.finalPackage}/bin/zennotes-server &
+          sleep 1
+          version="$(curl -sf -retry 10 http://127.0.0.1:7878/api/version | jq -r .version)"
+          [ "$version" = "${finalAttrs.version}" ]
+          sleep 1
+          kill %1
+          echo $version > $out
+        '';
+  };
+
+  meta = {
+    changelog = "https://github.com/ZenNotes/znserver/releases/tag/${finalAttrs.src.tag}";
+    description = "A server API for hosting remote ZenNotes vaults";
+    homepage = "https://zennotes.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      showhyt
+    ];
+    mainProgram = "zennotes-server";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ze/zennotes-server/update.sh b/pkgs/by-name/ze/zennotes-server/update.sh
new file mode 100755
index 000000000000..1fe076377f1d
--- /dev/null
+++ b/pkgs/by-name/ze/zennotes-server/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl jq nix
+
+set -euo pipefail
+file="$(dirname "$0")/package.nix"
+pkg="zennotes-server"
+
+nix-update "$pkg"
+
+version="$(nix eval --raw ".#${pkg}.version")"
+
+manifest_json="$(curl -sSL "https://raw.githubusercontent.com/ZenNotes/znserver/refs/tags/v${version}/web-artifact/manifest.json")"
+
+archive_url="$(jq -r '.archive.url' <<< "$manifest_json")"
+archive_sha256="$(jq -r '.archive.sha256' <<< "$manifest_json")"
+
+# Convert sha256 to sri hash
+archive_hash="$(nix hash convert --hash-algo sha256 --to sri $archive_sha256)"
+
+sed -i \
+  -e "/webArchive = fetchurl {/,/};/s#url = \"https://[^\"]*\"#url = \"${archive_url}\"#" \
+  -e "/webArchive = fetchurl {/,/};/s#hash = \"[^\"]*\"#hash = \"${archive_hash}\"#" \
+  "$file"
