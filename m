From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wizql: init at 1.7.2
Date: Sat, 21 Mar 2026 21:26:54 +0000
Message-ID: <502041.patch.980529d4cdf8@nixpkgs.nixlore.dev>
In-Reply-To: <502041@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041/commits/980529d4cdf824cc9d3e0cf9edbc5b9accfeee0e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizql/package.nix | 118 ++++++++++++++++++++++++++++++
 pkgs/by-name/wi/wizql/update.sh   |  52 +++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 pkgs/by-name/wi/wizql/package.nix
 create mode 100755 pkgs/by-name/wi/wizql/update.sh

diff --git a/pkgs/by-name/wi/wizql/package.nix b/pkgs/by-name/wi/wizql/package.nix
new file mode 100644
index 000000000000..7cde0e1d139c
--- /dev/null
+++ b/pkgs/by-name/wi/wizql/package.nix
@@ -0,0 +1,118 @@
+{
+  autoPatchelfHook,
+  desktop-file-utils,
+  dpkg,
+  fetchurl,
+  glib-networking,
+  gtk3,
+  lib,
+  libsoup_3,
+  stdenvNoCC,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  xdg-utils,
+  xdotool,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    sources = {
+      "aarch64-darwin" = {
+        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_aarch64.app.tar.gz";
+        hash = "sha256-z4szcm1/n3LeN0FAJ/o7JyjEMq0SaMKZYx6OC5YCAvw=";
+      };
+      "aarch64-linux" = {
+        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_arm64.deb";
+        hash = "sha256-8NjACvJtjpwN5YgmlUzv9KiZnLsmPCDNSZGmlPhveDQ=";
+      };
+      "x86_64-linux" = {
+        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_amd64.deb";
+        hash = "sha256-iLs9iRZAUzGaYNAK9IP5HrrwRYZfDnxKhP4Q+0Ov30I=";
+      };
+    };
+  in
+  {
+    pname = "wizql";
+    version = "1.7.2";
+
+    src = fetchurl (
+      sources.${stdenvNoCC.hostPlatform.system}
+        or (throw "wizql: unsupported system ${stdenvNoCC.hostPlatform.system}")
+    );
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      autoPatchelfHook
+      dpkg
+      wrapGAppsHook3
+    ];
+
+    buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      glib-networking
+      gtk3
+      libsoup_3
+      webkitgtk_4_1
+      xdotool
+    ];
+
+    installPhase =
+      if stdenvNoCC.hostPlatform.isLinux then
+        ''
+          runHook preInstall
+
+          cp --recursive usr "$out"
+          # Upstream links against libxdo.so.3, but xdotool 4 bumped the
+          # soname.  The libxdo functions WizQl uses (xdo_new, xdo_free and
+          # xdo_send_keysequence_window) have unchanged signatures.
+          patchelf --replace-needed libxdo.so.3 libxdo.so.4 "$out"/bin/WizQl
+
+          runHook postInstall
+        ''
+      else
+        ''
+          runHook preInstall
+
+          mkdir --parents "$out"/{Applications,bin}
+          cp --recursive . "$out"/Applications/WizQl.app
+          ln --symbolic \
+            "$out"/Applications/WizQl.app/Contents/MacOS/WizQl \
+            "$out"/bin/${finalAttrs.meta.mainProgram}
+
+          runHook postInstall
+        '';
+
+    # The deep-link plugin runs update-desktop-database and xdg-mime on every
+    # start and aborts the startup if either command is missing.
+    preFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      gappsWrapperArgs+=(
+        --prefix PATH : ${
+          lib.makeBinPath [
+            desktop-file-utils
+            xdg-utils
+          ]
+        }
+      )
+    '';
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      description = "Database client for PostgreSQL, MySQL, SQLite, MongoDB, DuckDB and more";
+      longDescription = ''
+        WizQl is a proprietary database client.  It queries MongoDB with
+        SQL, exposes databases as HTTP APIs, and supports PostgreSQL,
+        MySQL, SQLite, SQLCipher, MongoDB, DuckDB, LibSQL and IBM Db2.
+      '';
+      homepage = "https://wizql.com";
+      changelog = "https://github.com/razein97/Wizql-Issue-Tracker/releases/tag/${finalAttrs.version}";
+      license = lib.licenses.unfree;
+      mainProgram = "WizQl";
+      maintainers = with lib.maintainers; [ yiyu ];
+      platforms = lib.attrNames sources;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+)
diff --git a/pkgs/by-name/wi/wizql/update.sh b/pkgs/by-name/wi/wizql/update.sh
new file mode 100755
index 000000000000..2a787aaa1109
--- /dev/null
+++ b/pkgs/by-name/wi/wizql/update.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix
+# shellcheck shell=bash
+
+set -o errexit -o nounset -o pipefail
+
+cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../../.."
+
+curl_args=(--fail --location --silent --show-error)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(--user ":${GITHUB_TOKEN}")
+fi
+
+# The repository also publishes support packages under tags such as
+# wizql-support-0.0.1, so pick the highest numeric tag.  Many releases share
+# the same created_at date, so compare versions instead of trusting the order
+# of the API response.
+release="$(
+  curl "${curl_args[@]}" \
+    https://api.github.com/repos/razein97/Wizql-Issue-Tracker/releases?per_page=100 |
+    jq --exit-status '
+      map(select(.draft == false and .prerelease == false and (.tag_name | test("^[0-9]+(\\.[0-9]+)*$"))))
+      | max_by(.tag_name | split(".") | map(tonumber))'
+)"
+version="$(jq --exit-status --raw-output .tag_name <<<"${release}")"
+old_version="$(nix-instantiate --eval --raw --attr wizql.version)"
+
+if [[ "${version}" == "${old_version}" ]]; then
+  echo "wizql is already at ${version}"
+  exit 0
+fi
+
+# Collect every hash before editing package.nix, so that a release with a
+# missing asset leaves the file untouched.
+platforms="$(nix-instantiate --eval --json --strict --attr wizql.meta.platforms)"
+declare -A hashes=()
+for system in $(jq --raw-output '.[]' <<<"${platforms}"); do
+  old_url="$(nix-instantiate --eval --raw --system "${system}" --attr wizql.src.url)"
+  name="${old_url##*/}"
+  name="${name//"${old_version}"/"${version}"}"
+  digest="$(
+    jq --exit-status --raw-output --arg name "${name}" \
+      '.assets[] | select(.name == $name) | .digest | select(startswith("sha256:"))' \
+      <<<"${release}"
+  )"
+  hashes["${system}"]="$(nix-hash --type sha256 --to-sri "${digest#sha256:}")"
+done
+
+for system in "${!hashes[@]}"; do
+  update-source-version wizql "${version}" "${hashes[${system}]}" \
+    --system="${system}" --ignore-same-version --ignore-same-hash
+done
