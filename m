From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] cups-idprt-update-script: init
Date: Fri, 30 Oct 2026 19:07:37 +0000
Message-ID: <581082.patch.9acd6e978759@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/9acd6e978759a231022147977945bf00107d1e20
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 .../cu/cups-idprt-update-script/package.nix   | 33 +++++++++++++++++++
 .../cu/cups-idprt-update-script/update.sh     | 29 ++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-idprt-update-script/package.nix
 create mode 100755 pkgs/by-name/cu/cups-idprt-update-script/update.sh

diff --git a/pkgs/by-name/cu/cups-idprt-update-script/package.nix b/pkgs/by-name/cu/cups-idprt-update-script/package.nix
new file mode 100644
index 000000000000..5005d201526d
--- /dev/null
+++ b/pkgs/by-name/cu/cups-idprt-update-script/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  writeShellApplication,
+  curl,
+  coreutils,
+  gnugrep,
+  gnused,
+  nix,
+}:
+
+# Usage in a package: passthru.updateScript = [ (lib.getExe cups-idprt-update-script) "<model>" ];
+#
+# The driver download URLs on idprt.com embed a date and a random token, so
+# the current one is scraped from the download page of any model that uses the
+# driver.
+writeShellApplication {
+  name = "cups-idprt-update-script";
+  runtimeInputs = [
+    curl
+    coreutils
+    gnugrep
+    gnused
+    nix
+  ];
+  text = builtins.readFile ./update.sh;
+
+  meta = {
+    description = "Update script for the iDPRT CUPS driver packages";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "cups-idprt-update-script";
+  };
+}
diff --git a/pkgs/by-name/cu/cups-idprt-update-script/update.sh b/pkgs/by-name/cu/cups-idprt-update-script/update.sh
new file mode 100755
index 000000000000..e2f90b4e2dca
--- /dev/null
+++ b/pkgs/by-name/cu/cups-idprt-update-script/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env bash
+
+model=$1
+attr=$UPDATE_NIX_ATTR_PATH
+file=$(nix-instantiate --eval --strict -A "$attr.meta.position" | tr -d '"' | cut -d: -f1)
+
+url=$(curl -fsSL "https://www.idprt.com/downloads/$model?type=driver" \
+  | grep -oE 'https://[^"]+_linux_driver_v[0-9.]+\.(zip|tar\.gz)' | sort -u | head -n1)
+version=$(grep -oE '_v[0-9.]+\.(zip|tar\.gz)$' <<<"$url" | sed -E 's/^_v//; s/\.(zip|tar\.gz)$//')
+if [ -z "$url" ] || [ -z "$version" ]; then
+  echo "$attr: could not find driver download" >&2
+  exit 1
+fi
+
+oldVersion=$(nix-instantiate --eval --strict -A "$attr.version" | tr -d '"')
+if [ "$version" = "$oldVersion" ]; then
+  echo "$attr: already at $version"
+  exit 0
+fi
+
+hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "$url")")
+oldUrl=$(nix-instantiate --eval --strict -A "$attr.src.url" | tr -d '"')
+oldHash=$(nix-instantiate --eval --strict -A "$attr.src.outputHash" | tr -d '"')
+
+sed -i \
+  -e "s|^\(\s*version = \)\"$oldVersion\"|\1\"$version\"|" \
+  -e "s|$oldUrl|$url|" \
+  -e "s|$oldHash|$hash|" \
+  "$file"
