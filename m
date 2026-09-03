From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi-identity-endpoint: init at 4.2.0
Date: Thu, 03 Sep 2026 20:31:21 +0000
Message-ID: <559632.patch.299c6dc97328@nixpkgs.nixlore.dev>
In-Reply-To: <559632@nixpkgs.nixlore.dev>
References: <559632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559632/commits/299c6dc9732800fe247dc15e4039f194c74599b5
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/unifi-identity-endpoint/package.nix    | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/un/unifi-identity-endpoint/package.nix

diff --git a/pkgs/by-name/un/unifi-identity-endpoint/package.nix b/pkgs/by-name/un/unifi-identity-endpoint/package.nix
new file mode 100644
index 000000000000..212ca55bc398
--- /dev/null
+++ b/pkgs/by-name/un/unifi-identity-endpoint/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  xar,
+  cpio,
+  writeShellApplication,
+  curl,
+  gnused,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "unifi-identity-endpoint";
+  version = "4.2.0";
+
+  src = fetchurl {
+    name = "${finalAttrs.pname}-${finalAttrs.version}.pkg";
+    url = "https://fw-download.ubnt.com/data/uid-identity-standard-desktop-app/c832-macOS-4.2.0-86d50baf-9015-49c9-a767-724803c8b8b8.pkg";
+    hash = "sha256-R4iFGCzXoAYoMOfl1SwG2o80/2QXtrz2/YVS2++lEdc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    xar
+    cpio
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    xar -xf "$src"
+
+    mkdir app && (cd app && gzip -dc < ../UniFi_Endpoint.pkg/Payload | cpio -i)
+
+    find app -name '._*' -delete
+
+    sourceRoot=app
+    runHook postUnpack
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R "Applications/UniFi Endpoint.app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-unifi-identity-endpoint";
+    runtimeInputs = [
+      curl
+      gnused
+      common-updater-scripts
+    ];
+    text = ''
+      download_url="https://download.uid.ui.com/?app=DESKTOP-IDENTITY-STANDARD-MACOS"
+
+      final_url="$(curl --fail --silent --show-error --location --output /dev/null --write-out '%{url_effective}' "$download_url")"
+
+      new_version="$(printf '%s\n' "$final_url" | sed -nE 's#^.*macOS-([0-9]+(\.[0-9]+)*)-[^/]+\.pkg$#\1#p')"
+
+      if [[ -z "$new_version" ]]; then
+        echo "Unable to determine the version from:"
+        echo "$final_url"
+        exit 1
+      fi
+
+      if [[ "${finalAttrs.version}" == "$new_version" ]]; then
+        echo "The new version is the same as the old version."
+        exit 0
+      fi
+
+      update-source-version "${finalAttrs.pname}" "$new_version" "" "$final_url" --ignore-same-version
+    '';
+  });
+
+  meta = {
+    description = "UniFi Identity Endpoint — one-click WiFi, VPN and door access (Ubiquiti)";
+    longDescription = ''
+      UniFi Identity Endpoint is Ubiquiti's client application for site-managed UniFi
+      consoles (such as Dream Machines and Cloud Gateways), enabling frictionless local
+      and remote resource access for users.
+
+      Key features include:
+      - One-Click Wi-Fi connection to corporate networks without typing passwords.
+      - One-Click VPN for secure, encrypted remote access to local subnets.
+      - Door access integration and digital credential authorization via UniFi Access.
+      - Softphone features with UniFi Talk integration for taking workspace calls on desktop.
+    '';
+    homepage = "https://ui.com/identity";
+    downloadPage = "https://ui.com/download/app/identity-desktop";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    identifiers = {
+      cpeParts = {
+        part = "a";
+        vendor = "ui";
+        product = "unifi_identity_endpoint";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "generic";
+        spec = "ubiquiti/unifi-identity-endpoint@${finalAttrs.version}";
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
