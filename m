From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] noise-repellent: add updateScript that also updates libspecbleach;
Date: Sun, 25 Oct 2026 20:25:22 +0000
Message-ID: <578969.patch.987a27bb522f@nixpkgs.nixlore.dev>
In-Reply-To: <578969@nixpkgs.nixlore.dev>
References: <578969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578969/commits/987a27bb522fab6a9317ca8007da125cf39a8bd9
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins the libspecbleach version it requires. The new;update.sh bumps noise-repellent, reads the pinned tag from its;CMakeLists.txt and updates libspecbleach to match, so the bot opens;a single consistent PR instead of bumping libspecbleach on its own.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/no/noise-repellent/package.nix |  2 ++
 pkgs/by-name/no/noise-repellent/update.sh   | 22 +++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/by-name/no/noise-repellent/update.sh

diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
index a374cf49440f..f650a7806aba 100644
--- a/pkgs/by-name/no/noise-repellent/package.nix
+++ b/pkgs/by-name/no/noise-repellent/package.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Audio plugin for broadband noise reduction (LV2, VST3)";
     homepage = "https://github.com/lucianodato/noise-repellent";
diff --git a/pkgs/by-name/no/noise-repellent/update.sh b/pkgs/by-name/no/noise-repellent/update.sh
new file mode 100755
index 000000000000..75ae87fdb06a
--- /dev/null
+++ b/pkgs/by-name/no/noise-repellent/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update gnused
+
+set -euo pipefail
+
+nix-update noise-repellent "$@"
+
+if [ "$(nix-instantiate --eval --raw -A noise-repellent.version)" = "${UPDATE_NIX_OLD_VERSION:-}" ]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+# Upstream pins the libspecbleach tag it was built against; follow it.
+src=$(nix-build -A noise-repellent.src --no-out-link)
+specbleach_version=$(sed -n 's/^[[:space:]]*GIT_TAG[[:space:]]*v\([0-9.]*\).*/\1/p' "$src/CMakeLists.txt" | head -n1)
+
+if [ -z "$specbleach_version" ]; then
+  echo "Could not determine required libspecbleach version" >&2
+  exit 1
+fi
+
+nix-update libspecbleach --version="$specbleach_version"
