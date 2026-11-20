From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivliostyle: 11.2.0 -> 11.5.0
Date: Fri, 20 Nov 2026 05:38:16 +0000
Message-ID: <590742.patch.59252bfd4772@nixpkgs.nixlore.dev>
In-Reply-To: <590742@nixpkgs.nixlore.dev>
References: <590742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590742/commits/59252bfd477226413308eb3644e7b4a80c8bdcd4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivliostyle/package.nix | 45 +++++++++++++++++++------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
index 6d0ad9fd7e52..8f286815f66e 100644
--- a/pkgs/by-name/vi/vivliostyle/package.nix
+++ b/pkgs/by-name/vi/vivliostyle/package.nix
@@ -3,32 +3,34 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  nix-update-script,
 
   # build-time
   makeBinaryWrapper,
   nodejs,
   pnpmBuildHook,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_12,
+
+  versionCheckHook,
+  nix-update-script,
 
   chromium,
   defaultBrowser ? chromium,
 }:
 
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_12;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vivliostyle";
-  version = "11.2.0";
+  version = "11.5.0";
 
   src = fetchFromGitHub {
     owner = "vivliostyle";
     repo = "vivliostyle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AIzFccN9Q0qDe/x8gAGuVXFnzZNg9RIYB3y6Hm0mc+M=";
+    hash = "sha256-Mruulx2Zz98Xgqs452DeNu+OADTmyyedYt82bzilyg4=";
   };
 
   patches = [
@@ -41,8 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-zgsbTUtkotQ07YP2JktiNRF2KLAbEdXGFzoNPwzcNjY=";
+    fetcherVersion = 5;
+    hash = "sha256-AK1Q6Q7OyRDWO87WhIQepMAJaCVihocnAPIpF4x+waw=";
   };
 
   nativeBuildInputs = [
@@ -53,16 +55,34 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
   ];
 
+  buildInputs = [
+    nodejs
+  ];
+
   pnpmBuildFlags = [
     "--mode"
     "production"
   ];
 
+  preBuild = ''
+    # delete local pnpm so the build uses pkgs.pnpm
+    find . -name pnpm -path '*/.bin/pnpm' -delete
+  '';
+
   preInstall = ''
-    CI=true pnpm prune --prod --ignore-scripts
-    # Clean up broken symlinks left behind by `pnpm prune`
-    # https://github.com/pnpm/pnpm/issues/3645
-    find node_modules -xtype l -delete
+    # `pnpm prune` doesn't support monorepos, and with pnpm 12 it also tries
+    # to verify the lockfile against supply-chain policies over the network.
+    # Reinstall production dependencies only instead.
+    rm -rf node_modules
+    pnpm install \
+      --config.trust-lockfile=true \
+      --frozen-lockfile \
+      --ignore-scripts \
+      --offline \
+      --prod
+
+    # remove broken symlinks
+    find . -xtype l -delete
   '';
 
   installPhase = ''
@@ -85,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/vivliostyle $out/bin/vs
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
