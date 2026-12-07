From: "Tiebe Groosman" <tiebe@groosman.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitfocus-companion: add update script
Date: Mon, 07 Dec 2026 20:30:32 +0000
Message-ID: <598914.patch.d72ff33b4f5c@nixpkgs.nixlore.dev>
In-Reply-To: <598914@nixpkgs.nixlore.dev>
References: <598914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598914/commits/d72ff33b4f5ccaa0108ff8298d1d557ed083f8f3
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../builtin-surface-modules.json              | 12 ++++++++
 .../by-name/bi/bitfocus-companion/package.nix | 28 ++++++++-----------
 pkgs/by-name/bi/bitfocus-companion/update.sh  | 12 ++++++++
 3 files changed, 36 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
 create mode 100755 pkgs/by-name/bi/bitfocus-companion/update.sh

diff --git a/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json b/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
new file mode 100644
index 000000000000..07d2621d035e
--- /dev/null
+++ b/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
@@ -0,0 +1,12 @@
+{
+  "elgato-stream-deck": {
+    "version": "v1.5.3",
+    "tarUrl": "https://developer-module-builds.s4.bitfocus.io/surface/elgato-stream-deck/v1.5.3-b7816a7b0c12-cd2da536da8d/elgato-stream-deck-v1.5.3.tgz",
+    "tarSha": "cd2da536da8d2b9bbd851366187e0d888162371db1c706b96ca7f0000675d111"
+  },
+  "xkeys": {
+    "version": "v1.0.2",
+    "tarUrl": "https://s4.bitfocus.io/developer-module-builds/surface/xkeys/v1.0.2-876f00ee194faa57ec14468b7019bbaa516a9e6d/xkeys-v1.0.2.tgz",
+    "tarSha": "2d8243d166fdd21208b3c008899a2a2f1c4ab4c5a4a3daebc8f49db3d65809a7"
+  }
+}
diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index 09f6c4a2f696..1d5fabf4f68c 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -11,22 +11,18 @@
   libusb1,
   electron,
   makeWrapper,
-  nix-update-script,
 }:
 
 let
   yarn-berry = yarn-berry_4;
 
-  builtinSurfaces = {
-    elgato-stream-deck = fetchurl {
-      url = "https://developer-module-builds.s4.bitfocus.io/surface/elgato-stream-deck/v1.5.3-b7816a7b0c12-cd2da536da8d/elgato-stream-deck-v1.5.3.tgz";
-      hash = "sha256-zS2lNtqNK5u9hRNmGH4NiIFiNx2xxwa5bKfwAAZ10RE=";
-    };
-    xkeys = fetchurl {
-      url = "https://s4.bitfocus.io/developer-module-builds/surface/xkeys/v1.0.2-876f00ee194faa57ec14468b7019bbaa516a9e6d/xkeys-v1.0.2.tgz";
-      hash = "sha256-LYJD0Wb90hIIs8AIiZoqLxxKtMWko9rryPSds9ZYCac=";
-    };
-  };
+  builtinSurfaces = lib.mapAttrs (
+    _: surface:
+    fetchurl {
+      url = surface.tarUrl;
+      sha256 = surface.tarSha;
+    }
+  ) (lib.importJSON ./builtin-surface-modules.json);
 
   selectSystem =
     attrs:
@@ -52,7 +48,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-drg4hvKL2yB+kg4BjOo7yg38UgOE0gUupMee4PAQD2w=";
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   postPatch = ''
     # patch out git calls to generate version strings.
@@ -119,10 +115,10 @@ stdenv.mkDerivation rec {
     export YARN_CACHE_FOLDER="$PWD/.yarn/cache"
 
     # pre-populate builtin surface module cache to avoid network access during build
-    mkdir -p .cache/builtin-surfaces/elgato-stream-deck
-    tar -xzf ${builtinSurfaces.elgato-stream-deck} --strip-components=1 -C .cache/builtin-surfaces/elgato-stream-deck
-    mkdir -p .cache/builtin-surfaces/xkeys
-    tar -xzf ${builtinSurfaces.xkeys} --strip-components=1 -C .cache/builtin-surfaces/xkeys
+    ${lib.concatMapAttrsStringSep "\n" (name: surface: ''
+      mkdir -p .cache/builtin-surfaces/${lib.escapeShellArg name}
+      tar -xzf ${surface} --strip-components=1 -C .cache/builtin-surfaces/${lib.escapeShellArg name}
+    '') builtinSurfaces}
     sha256sum assets/builtin-surface-modules.json | awk '{print $1}' > .cache/builtin-surfaces-checksum.txt
 
     yarn dist ${platform}
diff --git a/pkgs/by-name/bi/bitfocus-companion/update.sh b/pkgs/by-name/bi/bitfocus-companion/update.sh
new file mode 100755
index 000000000000..868b55aa63e1
--- /dev/null
+++ b/pkgs/by-name/bi/bitfocus-companion/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils jq nix nix-update
+
+set -euo pipefail
+
+package=bitfocus-companion
+package_dir=$(dirname "$(realpath "$0")")
+
+nix-update "$package" "$@"
+src=$(nix-build --no-out-link --attr "$package.src")
+
+jq . "$src/assets/builtin-surface-modules.json" > "$package_dir/builtin-surface-modules.json"
