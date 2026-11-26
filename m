From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: rename to wiki-js_2
Date: Thu, 26 Nov 2026 14:41:32 +0000
Message-ID: <593664.patch.bce238b86ccb@nixpkgs.nixlore.dev>
In-Reply-To: <593664@nixpkgs.nixlore.dev>
References: <593664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593664/commits/bce238b86ccb5980a92698072a4189888d9fc5db
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wiki-js.nix |  8 ++--
 pkgs/by-name/wi/wiki-js/package.nix         | 49 -------------------
 pkgs/by-name/wi/wiki-js/update.sh           | 13 ------
 pkgs/by-name/wi/wiki-js_2/package.nix       | 52 +++++++++++++++++++++
 pkgs/by-name/wi/wiki-js_2/update.sh         | 13 ++++++
 pkgs/top-level/aliases.nix                  |  1 +
 6 files changed, 70 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wiki-js/package.nix
 delete mode 100755 pkgs/by-name/wi/wiki-js/update.sh
 create mode 100644 pkgs/by-name/wi/wiki-js_2/package.nix
 create mode 100755 pkgs/by-name/wi/wiki-js_2/update.sh

diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 619bd25c5c16..d4b30a68ad78 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -146,11 +146,11 @@ in
         PrivateTmp = true;
         ExecStartPre = [
           "${lib.getExe' pkgs.coreutils "ln"} -sf ${configFile} /var/lib/${cfg.stateDirectoryName}/config.yml"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/server /var/lib/${cfg.stateDirectoryName}"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/assets /var/lib/${cfg.stateDirectoryName}"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/package.json /var/lib/${cfg.stateDirectoryName}/package.json"
+          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js_2}/server /var/lib/${cfg.stateDirectoryName}"
+          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js_2}/assets /var/lib/${cfg.stateDirectoryName}"
+          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js_2}/package.json /var/lib/${cfg.stateDirectoryName}/package.json"
         ];
-        ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${pkgs.wiki-js}/server";
+        ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${pkgs.wiki-js_2}/server";
       };
     };
   };
diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
deleted file mode 100644
index 0043bb5ff201..000000000000
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wiki-js";
-  version = "2.5.317";
-
-  src = fetchurl {
-    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
-  };
-
-  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
-  # Unpacking into the parent directory would also copy `env-vars` into `$out`
-  # in the `installPhase` which ultimately means that the package retains
-  # references to build tools and the tarball.
-  preUnpack = ''
-    mkdir source
-    cd source
-  '';
-
-  sourceRoot = ".";
-
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r . $out
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) wiki-js; };
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://js.wiki/";
-    description = "Modern and powerful wiki app built on Node.js";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ minosimo ];
-  };
-})
diff --git a/pkgs/by-name/wi/wiki-js/update.sh b/pkgs/by-name/wi/wiki-js/update.sh
deleted file mode 100755
index 63015800e691..000000000000
--- a/pkgs/by-name/wi/wiki-js/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
-
-targetVersion="${1:-$latestTag}"
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version wiki-js "${targetVersion}"
-  nix-build -A wiki-js
-else
-  echo "wiki-js is already up-to-date"
-fi
diff --git a/pkgs/by-name/wi/wiki-js_2/package.nix b/pkgs/by-name/wi/wiki-js_2/package.nix
new file mode 100644
index 000000000000..fe1f8794c691
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-js_2/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wiki-js_2";
+  version = "2.5.317";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
+    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
+  };
+
+  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
+  # Unpacking into the parent directory would also copy `env-vars` into `$out`
+  # in the `installPhase` which ultimately means that the package retains
+  # references to build tools and the tarball.
+  preUnpack = ''
+    mkdir source
+    cd source
+  '';
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) wiki-js; };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    homepage = "https://docs.requarks.io/";
+    description = "Modern and powerful wiki app built on Node.js";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ minosimo ];
+  };
+})
diff --git a/pkgs/by-name/wi/wiki-js_2/update.sh b/pkgs/by-name/wi/wiki-js_2/update.sh
new file mode 100755
index 000000000000..7c4b95c90b51
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-js_2/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js_2" | tr -d '"')"
+latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki-v2.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
+
+targetVersion="${1:-$latestTag}"
+if [ ! "${oldVersion}" = "${targetVersion}" ]; then
+  update-source-version wiki-js_2 "${targetVersion}"
+  nix-build -A wiki-js_2
+else
+  echo "wiki-js is already up-to-date"
+fi
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5880831c4756..29e65383cc8e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2938,6 +2938,7 @@ mapAliases {
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
+  wiki-js = throw "`wiki-js` has been renamed to `wiki-js_2`"; # Added 2026-11-26
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
   windsurf = warnAlias "'windsurf' has been rebranded and replaced as 'devin-desktop'" devin-desktop;
