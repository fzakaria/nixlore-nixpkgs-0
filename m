From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sql-formatter: 15.7.4 -> 15.9.0
Date: Sat, 31 Oct 2026 20:14:01 +0000
Message-ID: <581519.patch.24688d447a85@nixpkgs.nixlore.dev>
In-Reply-To: <581519@nixpkgs.nixlore.dev>
References: <581519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581519/commits/24688d447a85d934d093e6fc0fd2d8f09556a3e9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from yarn to pnpm in this range, so the package now
uses fetchPnpmDeps and pnpmConfigHook with pnpm_11, and installs the
built output together with the production dependencies by hand.

Release notes: https://github.com/sql-formatter-org/sql-formatter/releases/tag/v15.9.0

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sq/sql-formatter/package.nix | 57 ++++++++++++++++++-----
 1 file changed, 45 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sq/sql-formatter/package.nix b/pkgs/by-name/sq/sql-formatter/package.nix
index 366882296017..866e2aacc166 100644
--- a/pkgs/by-name/sq/sql-formatter/package.nix
+++ b/pkgs/by-name/sq/sql-formatter/package.nix
@@ -1,37 +1,70 @@
 {
   lib,
   stdenv,
-  fetchYarnDeps,
   fetchFromGitHub,
-  yarnBuildHook,
-  yarnConfigHook,
-  yarnInstallHook,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_11,
   nodejs,
+  makeBinaryWrapper,
   nix-update-script,
 }:
+let
+  pnpm = pnpm_11;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sql-formatter";
-  version = "15.7.4";
+  version = "15.9.0";
 
   src = fetchFromGitHub {
     owner = "sql-formatter-org";
     repo = "sql-formatter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cUTijVuBerUlK8xDbq1u6f0P6aSgXjcDaTf/F9jMBAA=";
+    hash = "sha256-nVzmQ9rg+1FYKJXc0K05aEgkdJZIIdyyH/U6eE7AW2Y=";
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-zcCYGTuaPkizZHc4K6RAPWwMnP5LtnyaLbF9xcPpNBs=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      src
+      version
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-EH8Jj7tbIKFc0lcLK5WyWZzMPC53qKWCNyGYtQHTh8o=";
   };
 
   nativeBuildInputs = [
-    yarnBuildHook
-    yarnConfigHook
-    yarnInstallHook
     nodejs
+    pnpmConfigHook
+    pnpm
+    makeBinaryWrapper
   ];
 
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    CI=true pnpm prune --prod --ignore-scripts
+    find node_modules -xtype l -delete
+    rm -f node_modules/.modules.yaml node_modules/.pnpm-workspace-state-v1.json
+
+    mkdir -p $out/lib/node_modules/sql-formatter
+    cp -r package.json bin dist node_modules $out/lib/node_modules/sql-formatter/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/sql-formatter \
+      --add-flags $out/lib/node_modules/sql-formatter/bin/sql-formatter-cli.cjs
+
+    runHook postInstall
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
