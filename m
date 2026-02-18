From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverfort-client: 3.7.5 -> 3.7.6
Date: Wed, 18 Feb 2026 18:39:24 +0000
Message-ID: <491833.patch.6efbdd93ed3f@nixpkgs.nixlore.dev>
In-Reply-To: <491833@nixpkgs.nixlore.dev>
References: <491833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491833/commits/6efbdd93ed3ff7e6364d5dc1b75ff403c08ffa1d
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Silverfort obfuscates their client code now, which makes
patching a bit harder. Let's switch to substituteInPlace instead of a
using patch file and upgrade to `3.7.6`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../dont-delete-envfile.patch                 | 17 -------------
 pkgs/by-name/si/silverfort-client/package.nix | 25 ++++++++++---------
 2 files changed, 13 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch

diff --git a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
deleted file mode 100644
index 038ade321398..000000000000
--- a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/build/electron/main.js b/build/electron/main.js
-index ca36c4b..dbea8c6 100644
---- a/build/electron/main.js
-+++ b/build/electron/main.js
-@@ -324,12 +324,6 @@ const readEnvVars = async () => {
-             disableStartup = envVariables.SF_DISABLE_STARTUP;
-         }
- 
--        try {
--            await fsPromises.unlink(configFileName, { force: true });
--        } catch (err) {
--            log.error(`failed to delete env file (${configFileName})`, err.toString());
--        }
--
-         log.info(`Env vars loaded from file. (${configFileName}) `);
- 
-         return { url, id };
diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
index 4ce23a1efb4f..345a1b162176 100644
--- a/pkgs/by-name/si/silverfort-client/package.nix
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "silverfort-client";
-  version = "3.7.5";
+  version = "3.7.6";
 
   src = requireFile rec {
     name = "${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-eOkSVoucMiGH4sTnC8/3sWMyT9DpnGEYXX+1y2ULDBg=";
+    hash = "sha256-r/za9JNQoVVowYp3DQ7nHfS+W74v5SZWOmRmIiRvOKw=";
     message = ''
       Due to the commercial license of Silverfort, Nix is unable to download
       Silverfort automatically. Please download ${name} manually and add it
@@ -61,11 +61,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    asar extract "opt/Silverfort Client/resources/app.asar" $TMP/work
+
+    # By default, Silverfort will delete the envfile after it has been read one time.
+    # This file is located at "~/.config/Silverfort Client/config.env" and can be configured
+    # to store environment variables in JSON format.
+    # For example: `{"SF_MESSAGING_URL":"https://example-sdms-server.net"}`
+    substituteInPlace $TMP/work/build/electron/main.js --replace-fail \
+      'try{await fsPromises.unlink(t,{force:!0})}catch(e){log.error(`failed to delete env file (''${t})`,e.toString())}' ""
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    asar extract "opt/Silverfort Client/resources/app.asar" $TMP/work
-
     # Remove unneeded files
     rm $TMP/work/build/{"public assests.zip",robots.txt}
 
@@ -74,16 +83,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm444 $TMP/work/build/favicon.ico $out/share/icons/hicolor/256x256/apps/silverfort-client.png
     install -Dm444 $TMP/work/build/logo512.png $out/share/icons/hicolor/512x512/apps/silverfort-client.png
 
-    # By default, Silverfort will delete the envfile after it has been read one time.
-    # This file is located at "~/.config/Silverfort Client/config.env" and can be configured
-    # to store environment variables in JSON format.
-    # For example: `{"SF_MESSAGING_URL":"https://example-sdms-server.net"}`
-    patch -d $TMP/work -p1 < ${./dont-delete-envfile.patch}
-
     asar pack $TMP/work $out/share/silverfort-client/resources/app.asar
 
-    rm -rf $TMP/work
-
     runHook postInstall
   '';
 
