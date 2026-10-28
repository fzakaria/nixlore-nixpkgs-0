From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencode-desktop: fix build with 2.2.0
Date: Wed, 28 Oct 2026 17:04:54 +0000
Message-ID: <580132.patch.8705f772a3b4@nixpkgs.nixlore.dev>
In-Reply-To: <580132@nixpkgs.nixlore.dev>
References: <580132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580132/commits/8705f772a3b44200af297f76d4ffdf104d48b79f
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 6f6fedce4cd1..36204c4e25b3 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
                        'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
     ''
     + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-      substituteInPlace packages/desktop/scripts/utils.ts \
+      substituteInPlace packages/desktop/script/utils.ts \
         --replace-fail 'await $`codesign --force --sign - ''${dest}`' 'true'
     ''
     + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
@@ -114,11 +114,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p resources/icons
     cp -R icons/prod/* resources/icons/
 
-    export OPENCODE_CLI_DIST="$TMPDIR/desktop-cli"
-    cli_package=$(bun -e 'import { getCurrentCli } from "./scripts/utils.ts"; console.log(getCurrentCli().package.replace("@opencode/", ""))')
-    mkdir -p "$OPENCODE_CLI_DIST/$cli_package/bin"
-    cp ${lib.getExe opencode} "$OPENCODE_CLI_DIST/$cli_package/bin/opencode"
-    echo '{"version":"${opencode.version}"}' > "$OPENCODE_CLI_DIST/$cli_package/package.json"
+    cli_package=$(bun -e 'import { getCurrentCli } from "./script/utils.ts"; console.log(getCurrentCli().package.replace("@opencode/", ""))')
+    mkdir -p "../cli/dist/$cli_package/bin"
+    cp ${lib.getExe opencode} "../cli/dist/$cli_package/bin/opencode"
+    echo '{"version":"${opencode.version}"}' > "../cli/dist/$cli_package/package.json"
 
     # Build with electron-vite
     bun run build
