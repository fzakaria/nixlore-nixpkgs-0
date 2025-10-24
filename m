From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverfort-client: init at 3.7.5
Date: Fri, 24 Oct 2025 19:59:28 +0000
Message-ID: <455350.patch.a79cfd8e580e@nixpkgs.nixlore.dev>
In-Reply-To: <455350@nixpkgs.nixlore.dev>
References: <455350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455350/commits/a79cfd8e580e9cf928e93595c2c9c1855a15cfc4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../dont-delete-envfile.patch                 |  17 +++
 pkgs/by-name/si/silverfort-client/package.nix | 104 ++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
 create mode 100644 pkgs/by-name/si/silverfort-client/package.nix

diff --git a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
new file mode 100644
index 000000000000..038ade321398
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
@@ -0,0 +1,17 @@
+diff --git a/build/electron/main.js b/build/electron/main.js
+index ca36c4b..dbea8c6 100644
+--- a/build/electron/main.js
++++ b/build/electron/main.js
+@@ -324,12 +324,6 @@ const readEnvVars = async () => {
+             disableStartup = envVariables.SF_DISABLE_STARTUP;
+         }
+ 
+-        try {
+-            await fsPromises.unlink(configFileName, { force: true });
+-        } catch (err) {
+-            log.error(`failed to delete env file (${configFileName})`, err.toString());
+-        }
+-
+         log.info(`Env vars loaded from file. (${configFileName}) `);
+ 
+         return { url, id };
diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
new file mode 100644
index 000000000000..4ce23a1efb4f
--- /dev/null
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenvNoCC,
+  requireFile,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  asar,
+  dpkg,
+  electron,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "silverfort-client";
+  version = "3.7.5";
+
+  src = requireFile rec {
+    name = "${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-eOkSVoucMiGH4sTnC8/3sWMyT9DpnGEYXX+1y2ULDBg=";
+    message = ''
+      Due to the commercial license of Silverfort, Nix is unable to download
+      Silverfort automatically. Please download ${name} manually and add it
+      to the Nix store using \`nix-prefetch-url file:///\$PWD/${name}\`.
+      It is recommended to add this file to the garbage collector root
+      to prevent grabage collection.
+    '';
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asar
+    copyDesktopItems
+    dpkg
+    wrapGAppsHook3
+  ];
+
+  # Prevent double wrapping
+  dontWrapGApps = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "silverfort-client";
+      desktopName = "Silverfort Client";
+      genericName = "Multi-factor authentication client";
+      comment = "Silverfort Desktop Messaging Client";
+      icon = "silverfort-client";
+      exec = "silverfort-client";
+      categories = [
+        "Utility"
+        "Security"
+      ];
+      keywords = [
+        "2fa"
+        "authentication"
+        "factor"
+        "mfa"
+        "multi"
+      ];
+      startupWMClass = "Silverfort Client";
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    asar extract "opt/Silverfort Client/resources/app.asar" $TMP/work
+
+    # Remove unneeded files
+    rm $TMP/work/build/{"public assests.zip",robots.txt}
+
+    # Install icons
+    install -Dm444 $TMP/work/build/logo192.png $out/share/icons/hicolor/192x192/apps/silverfort-client.png
+    install -Dm444 $TMP/work/build/favicon.ico $out/share/icons/hicolor/256x256/apps/silverfort-client.png
+    install -Dm444 $TMP/work/build/logo512.png $out/share/icons/hicolor/512x512/apps/silverfort-client.png
+
+    # By default, Silverfort will delete the envfile after it has been read one time.
+    # This file is located at "~/.config/Silverfort Client/config.env" and can be configured
+    # to store environment variables in JSON format.
+    # For example: `{"SF_MESSAGING_URL":"https://example-sdms-server.net"}`
+    patch -d $TMP/work -p1 < ${./dont-delete-envfile.patch}
+
+    asar pack $TMP/work $out/share/silverfort-client/resources/app.asar
+
+    rm -rf $TMP/work
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeBinaryWrapper "${lib.getExe electron}" $out/bin/silverfort-client \
+      --add-flags "$out/share/silverfort-client/resources/app.asar" \
+      --set-default ELECTRON_IS_DEV 0 \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  meta = {
+    description = "Silverfort multi-factor authentication client";
+    homepage = "https://www.silverfort.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "silverfort-client";
+  };
+})
