From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openasar: support custom distro updater endpoints
Date: Thu, 14 May 2026 01:33:08 +0000
Message-ID: <519974.patch.718dc405a02a@nixpkgs.nixlore.dev>
In-Reply-To: <519974@nixpkgs.nixlore.dev>
References: <519974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519974/commits/718dc405a02a7f75fee1c92ce69d370c85a45e35
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openasar/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index da1f7016f4b1..a14bd59f705b 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -27,6 +27,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Hardcode unzip path
     substituteInPlace ./src/updater/moduleUpdater.js \
       --replace \'unzip\' \'${unzip}/bin/unzip\'
+    # Let custom distro updater endpoints install under user data instead of
+    # requiring Discord's mutable app-* root layout.
+    substituteInPlace ./src/updater/updater.js \
+      --replace-fail \
+        "const root_path = paths.getRootPath();" \
+        "const root_path = paths.getRootPath() ?? (repository_url !== 'https://updates.discord.com/' ? paths.getUserData() : null);"
+    substituteInPlace ./src/splash/index.js \
+      --replace-fail \
+        "await inst.startCurrentVersion({});" \
+        "await inst.startCurrentVersion({}, { allowObsoleteHost: require('../Constants').NEW_UPDATE_ENDPOINT !== 'https://updates.discord.com/' && settings.get('SKIP_HOST_UPDATE') });"
     # Remove auto-update feature
     echo "module.exports = async () => log('AsarUpdate', 'Removed');" > ./src/asarUpdate.js
   '';
