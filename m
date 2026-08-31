From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkwarden: shrink runtime dependencies size
Date: Mon, 31 Aug 2026 21:29:04 +0000
Message-ID: <558562.patch.32b4fd916825@nixpkgs.nixlore.dev>
In-Reply-To: <558562@nixpkgs.nixlore.dev>
References: <558562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558562/commits/32b4fd916825f9e6a5fea4abf51dcf04d54962c1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size goes from 1.3GB to 955MB with no downsides. Would like to
remove other dependencies since this still feels very large(1.7GB total
closure size including this package), but whatever. Pretty quick and
easy size savings.
---
 pkgs/by-name/li/linkwarden/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index efaa7f835963..069df7216d42 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -154,6 +154,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     # Shrink closure a bit
+    # Remove postinstall for web, fails to clean out dev deps without this.
+    substituteInPlace apps/web/package.json \
+      --replace-fail 'playwright install --with-deps chromium' ""
+    yarn workspaces focus --production linkwarden @linkwarden/web @linkwarden/worker
     shopt -s extglob
     rm -rf node_modules/bcrypt node_modules/@next/swc-* node_modules/lightningcss* node_modules/react-native* node_modules/@react-native* \
       node_modules/expo* node_modules/@expo node_modules/.bin/!(next|tsx) node_modules/zeego/node_modules/.bin node_modules/@react-navigation/native* \
@@ -168,7 +172,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r packages $out/share/linkwarden/
     cp -r node_modules $out/share/linkwarden/
     cp -r node_modules/.bin $out/share/linkwarden/node_modules/
-    rm -r $out/share/linkwarden/node_modules/@linkwarden/{mobile,react-native-render-html}
 
     echo "#!${lib.getExe bash} -e
     export DATABASE_URL=\''${DATABASE_URL-"postgresql://\$DATABASE_USER:\$POSTGRES_PASSWORD@\$DATABASE_HOST:\$DATABASE_PORT/\$DATABASE_NAME"}
