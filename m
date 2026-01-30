From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pelican-panel: init at 1.0.0-beta33
Date: Fri, 30 Jan 2026 21:58:42 +0000
Message-ID: <485480.patch.a2cec70d0a6c@nixpkgs.nixlore.dev>
In-Reply-To: <485480@nixpkgs.nixlore.dev>
References: <485480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485480/commits/a2cec70d0a6c30bce8cf068379137c6a1f05a1a4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-panel/package.nix | 79 +++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelican-panel/package.nix

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
new file mode 100644
index 000000000000..626ab9ac9490
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -0,0 +1,79 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  fetchYarnDeps,
+  lib,
+  nodejs,
+  php85,
+  php85Packages,
+  stdenvNoCC,
+  yarnConfigHook,
+  dataDir ? "/var/lib/pelican-panel",
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pelican-panel";
+  version = "1.0.0-beta33";
+
+  src = fetchFromGitHub {
+    owner = "pelican-dev";
+    repo = "panel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+nP6J+ZdtWtR4bo8DQkvnS5jVbjvxITnWvwkR+izOYY=";
+  };
+
+  buildInputs = [ php85 ];
+
+  nativeBuildInputs = [
+    nodejs
+    php85.composerHooks2.composerInstallHook
+    php85Packages.composer
+    yarnConfigHook
+  ];
+
+  composerVendor = php85.mkComposerVendor {
+    inherit (finalAttrs)
+      pname
+      src
+      version
+      ;
+    composerNoDev = true;
+    composerNoPlugins = true;
+    composerNoScripts = true;
+    composerStrictValidation = true;
+    strictDeps = true;
+    vendorHash = "sha256-oBTmBlm31/AjPB0C0vgA94+6WMPG+IBMql3a2H+SjfQ=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-VLero9gHqkh6svauRSwZf2ASpEBu9iQcPUx+J77SR+o=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn run build
+
+    cp -r public/build $out/share/php/pelican-panel/public
+
+    chmod -R u+w $out/share
+    mv $out/share/php/pelican-panel/* $out/
+
+    rm -rf $out/share $out/plugins $out/storage $out/bootstrap/cache
+    ln -s ${dataDir}/.env $out/.env
+    ln -s ${dataDir}/plugins $out/plugins
+    ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
+    ln -s ${dataDir}/storage $out/storage
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free game server control panel offering high flying security";
+    changelog = "https://github.com/pelican-dev/panel/releases/tag/v${finalAttrs.version}";
+    homepage = "https://pelican.dev";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.all;
+  };
+})
