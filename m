From: "PadowYT2" <me@padow.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pterodactyl-panel: init at 1.15.1
Date: Tue, 28 Oct 2025 18:25:36 +0000
Message-ID: <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521/commits/ee3ccfdce2ec055aaa6476cef8aa6bee0fdef457
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pterodactyl-panel/package.nix | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/pt/pterodactyl-panel/package.nix

diff --git a/pkgs/by-name/pt/pterodactyl-panel/package.nix b/pkgs/by-name/pt/pterodactyl-panel/package.nix
new file mode 100644
index 000000000000..c2b3b4751033
--- /dev/null
+++ b/pkgs/by-name/pt/pterodactyl-panel/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  php83,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs_24,
+  dataDir ? "/var/lib/pterodactyl-panel",
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "pterodactyl-panel";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "pterodactyl";
+    repo = "panel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ifhOX7nXUj+ZSAHdgO1RRwL2Z7PurqoKhFmJ7p06Uk=";
+  };
+
+  buildInputs = [ php83 ];
+  nativeBuildInputs = [
+    nodejs_24
+    yarnConfigHook
+    yarnBuildHook
+    php83.packages.composer
+    php83.composerHooks2.composerInstallHook
+  ];
+
+  composerVendor = php83.mkComposerVendor {
+    inherit (finalAttrs) pname src version;
+    composerNoDev = true;
+    composerNoPlugins = true;
+    composerNoScripts = true;
+    composerStrictValidation = true;
+    strictDeps = true;
+    vendorHash = "sha256-+q2e5R/YMzg8PttAA1lA+bANE6IZiDT0EybGeUwVHaU=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-OvoTRw66wi3zLeWUpWGHIbYFYqSYrlEOEUYJ1Hg0ApM=";
+  };
+
+  env.NODE_OPTIONS = "--openssl-legacy-provider";
+  yarnBuildScript = "build:production";
+
+  postPatch = ''
+    substituteInPlace config/app.php --replace-fail "'canary'" "'${finalAttrs.version}'"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    chmod -R u+w $out/share
+    mv $out/share/php/pterodactyl-panel/* $out/
+
+    rm -rf $out/share $out/storage $out/bootstrap/cache $out/node_modules
+    ln -s ${dataDir}/storage $out/storage
+    ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
+    ln -s ${dataDir}/.env $out/.env
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free, open-source game server management panel";
+    homepage = "https://pterodactyl.io";
+    changelog = "https://github.com/pterodactyl/panel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ padowyt2 ];
+    platforms = lib.platforms.all;
+  };
+})
