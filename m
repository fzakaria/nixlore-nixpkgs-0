From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] bluesky-pdsadmin: rename from pdsadmin
Date: Wed, 20 Aug 2025 16:40:44 +0000
Message-ID: <435318.patch.0d3341fd86f7@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/0d3341fd86f773c4c4af4a84013fbaeb24dfc483
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pdsadmin/package.nix  | 57 +++++++++++++++++++
 .../bluesky-pdsadmin/pdsadmin-offline.patch   | 24 ++++++++
 pkgs/by-name/pd/pdsadmin/package.nix          | 57 -------------------
 .../pd/pdsadmin/pdsadmin-offline.patch        | 24 --------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 82 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluesky-pdsadmin/package.nix
 create mode 100644 pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
 delete mode 100644 pkgs/by-name/pd/pdsadmin/package.nix
 delete mode 100644 pkgs/by-name/pd/pdsadmin/pdsadmin-offline.patch

diff --git a/pkgs/by-name/bl/bluesky-pdsadmin/package.nix b/pkgs/by-name/bl/bluesky-pdsadmin/package.nix
new file mode 100644
index 000000000000..2af62adeed01
--- /dev/null
+++ b/pkgs/by-name/bl/bluesky-pdsadmin/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  bash,
+  bluesky-pds,
+  makeBinaryWrapper,
+  jq,
+  curl,
+  openssl,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pdsadmin";
+  inherit (bluesky-pds) version src;
+
+  patches = [ ./pdsadmin-offline.patch ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  buildInputs = [ bash ];
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    substituteInPlace pdsadmin.sh \
+      --replace-fail NIXPKGS_PDSADMIN_ROOT $out
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 pdsadmin.sh $out/lib/pds/pdsadmin.sh
+    install -Dm755 pdsadmin/*.sh $out/lib/pds
+    makeWrapper "$out/lib/pds/pdsadmin.sh" "$out/bin/pdsadmin" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          jq
+          curl
+          openssl
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Admin scripts for Bluesky Personal Data Server (PDS)";
+    inherit (bluesky-pds.meta) homepage license;
+    maintainers = with lib.maintainers; [ t4ccer ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pdsadmin";
+  };
+})
diff --git a/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch b/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
new file mode 100644
index 000000000000..0b3fbee916c3
--- /dev/null
+++ b/pkgs/by-name/bl/bluesky-pdsadmin/pdsadmin-offline.patch
@@ -0,0 +1,24 @@
+diff --git a/pdsadmin.sh b/pdsadmin.sh
+index 913d2b4..b09c20c 100644
+--- a/pdsadmin.sh
++++ b/pdsadmin.sh
+@@ -15,16 +15,11 @@ if [[ "${EUID}" -ne 0 ]]; then
+   exit 1
+ fi
+ 
+-# Download the script, if it exists.
+-SCRIPT_URL="${PDSADMIN_BASE_URL}/${COMMAND}.sh"
+-SCRIPT_FILE="$(mktemp /tmp/pdsadmin.${COMMAND}.XXXXXX)"
++SCRIPT_FILE="NIXPKGS_PDSADMIN_ROOT/lib/pds/${COMMAND}.sh"
+ 
+-if ! curl --fail --silent --show-error --location --output "${SCRIPT_FILE}" "${SCRIPT_URL}"; then
++if ! [ -f "${SCRIPT_FILE}" ]; then
+   echo "ERROR: ${COMMAND} not found"
+   exit 2
+ fi
+ 
+-chmod +x "${SCRIPT_FILE}"
+-if "${SCRIPT_FILE}" "$@"; then
+-  rm --force "${SCRIPT_FILE}"
+-fi
++"${SCRIPT_FILE}" "$@"
diff --git a/pkgs/by-name/pd/pdsadmin/package.nix b/pkgs/by-name/pd/pdsadmin/package.nix
deleted file mode 100644
index 3e3e12164f0f..000000000000
--- a/pkgs/by-name/pd/pdsadmin/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenvNoCC,
-  bash,
-  pds,
-  makeBinaryWrapper,
-  jq,
-  curl,
-  openssl,
-  lib,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "pdsadmin";
-  inherit (pds) version src;
-
-  patches = [ ./pdsadmin-offline.patch ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  buildInputs = [ bash ];
-
-  strictDeps = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    substituteInPlace pdsadmin.sh \
-      --replace-fail NIXPKGS_PDSADMIN_ROOT $out
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 pdsadmin.sh $out/lib/pds/pdsadmin.sh
-    install -Dm755 pdsadmin/*.sh $out/lib/pds
-    makeWrapper "$out/lib/pds/pdsadmin.sh" "$out/bin/pdsadmin" \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          jq
-          curl
-          openssl
-        ]
-      }"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Admin scripts for Bluesky Personal Data Server (PDS)";
-    inherit (pds.meta) homepage license;
-    maintainers = with lib.maintainers; [ t4ccer ];
-    platforms = lib.platforms.unix;
-    mainProgram = "pdsadmin";
-  };
-})
diff --git a/pkgs/by-name/pd/pdsadmin/pdsadmin-offline.patch b/pkgs/by-name/pd/pdsadmin/pdsadmin-offline.patch
deleted file mode 100644
index 0b3fbee916c3..000000000000
--- a/pkgs/by-name/pd/pdsadmin/pdsadmin-offline.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/pdsadmin.sh b/pdsadmin.sh
-index 913d2b4..b09c20c 100644
---- a/pdsadmin.sh
-+++ b/pdsadmin.sh
-@@ -15,16 +15,11 @@ if [[ "${EUID}" -ne 0 ]]; then
-   exit 1
- fi
- 
--# Download the script, if it exists.
--SCRIPT_URL="${PDSADMIN_BASE_URL}/${COMMAND}.sh"
--SCRIPT_FILE="$(mktemp /tmp/pdsadmin.${COMMAND}.XXXXXX)"
-+SCRIPT_FILE="NIXPKGS_PDSADMIN_ROOT/lib/pds/${COMMAND}.sh"
- 
--if ! curl --fail --silent --show-error --location --output "${SCRIPT_FILE}" "${SCRIPT_URL}"; then
-+if ! [ -f "${SCRIPT_FILE}" ]; then
-   echo "ERROR: ${COMMAND} not found"
-   exit 2
- fi
- 
--chmod +x "${SCRIPT_FILE}"
--if "${SCRIPT_FILE}" "$@"; then
--  rm --force "${SCRIPT_FILE}"
--fi
-+"${SCRIPT_FILE}" "$@"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d9fe32914892..37bc5cc86a6b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1585,6 +1585,7 @@ mapAliases {
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20
   pdf4tcl = tclPackages.pdf4tcl; # Added 2024-10-02
   pds = lib.warnOnInstantiate "'pds' has been renamed to 'bluesky-pds'" bluesky-pds; # Added 2025-08-20
+  pdsadmin = lib.warnOnInstantiate "'pdsadmin' has been renamed to 'bluesky-pdsadmin'" bluesky-pdsadmin; # Added 2025-08-20
   peach = asouldocs; # Added 2022-08-28
   percona-server_innovation = lib.warnOnInstantiate "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-server; # Added 2024-10-13
   percona-server_lts = percona-server; # Added 2024-10-13
