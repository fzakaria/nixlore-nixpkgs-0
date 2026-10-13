From: "Chris Portela" <chris@chrisportela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openclaw: 2026.6.33 -> 2026.10.3
Date: Tue, 13 Oct 2026 21:30:32 +0000
Message-ID: <573781.patch.8d1f4993db23@nixpkgs.nixlore.dev>
In-Reply-To: <573781@nixpkgs.nixlore.dev>
References: <573781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573781/commits/8d1f4993db233912d3cffef3ee88fee9e106e7bd
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openclaw/openclaw/releases/tag/v2026.10.3

- Switch to Node.js 24, as upstream now requires node >=24.16.0.
- Set OPENCLAW_TSDOWN_MAX_OLD_SPACE_MB, since the build refuses to pick
  a heap size when it cannot see a cgroup memory limit (as in the Nix
  sandbox).
- Fetch pnpm deps with --package-import-method=hardlink. Upstream now
  sets packageImportMethod = clone-or-copy, which copies every package
  out of the store on filesystems without reflinks and exhausts build
  space. This does not affect the fetched store contents.
- Install the packages/ workspace directory, which node_modules/@openclaw/*
  now symlinks into (e.g. @openclaw/ai is needed at runtime).
- Remove the dangling @openclaw/example-ai-chat workspace link.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openclaw/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 5311c50cb236..1d528aa553d8 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -6,15 +6,15 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm_11,
-  nodejs-slim_22,
+  nodejs-slim_24,
   makeWrapper,
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.6.33",
+  version ? "2026.10.3",
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
+  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
@@ -24,24 +24,31 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OdH5olBLDGQYCtR2ElbzcQ2+Hgy3cZDixkIwmSPh9Xw=";
+    hash = "sha256-eNcTYmHZyPiVKOsqdafGBJ//XFQXfsS+2sRsIJ733/o=";
   };
 
-  pnpmDepsHash = "sha256-eVyR8SVp0SyjflFomvgn9dgAqvXIUgjCYc5NICxxIg8=";
+  pnpmDepsHash = "sha256-BeFsc1+hvLA4ic+q4Bv4OZu4Py8efvzcRH8xmjHafUE=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
+    # Fetch-only: hardlink instead of upstream's clone-or-copy, which copies every
+    # platform's packages and needs >18G of scratch space. Store output is unchanged.
+    pnpmInstallFlags = [ "--package-import-method=hardlink" ];
     hash = finalAttrs.pnpmDepsHash;
   };
 
   buildInputs = [ rolldown ];
 
+  # The build refuses to pick a heap size when it cannot see a cgroup memory
+  # limit, which is the case in the Nix sandbox.
+  env.OPENCLAW_TSDOWN_MAX_OLD_SPACE_MB = "8192";
+
   nativeBuildInputs = [
     pnpmConfigHook
     pnpm
-    nodejs-slim_22
+    nodejs-slim_24
     makeWrapper
     installShellFiles
   ];
@@ -75,20 +82,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
 
     cp --reflink=auto -r package.json dist node_modules $libdir/
-    cp --reflink=auto -r docs skills patches extensions qa $libdir/
+    cp --reflink=auto -r docs skills patches extensions packages qa $libdir/
     mkdir -p $libdir/src
     cp --reflink=auto -r src/agents $libdir/src/
 
     rm -f $libdir/node_modules/.pnpm/node_modules/clawdbot \
       $libdir/node_modules/.pnpm/node_modules/moltbot \
-      $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui
+      $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui \
+      $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat
 
     # Remove broken symlinks created by pnpm workspace linking in extensions
-    find $libdir/extensions -xtype l -delete
+    find $libdir/extensions $libdir/packages -xtype l -delete
     # Remove symlinks pointing back to the build sandbox
     find $libdir/dist/extensions -type l -lname "$NIX_BUILD_TOP/*" -delete
 
-    makeWrapper ${lib.getExe nodejs-slim_22} $out/bin/openclaw \
+    makeWrapper ${lib.getExe nodejs-slim_24} $out/bin/openclaw \
       --add-flags "$libdir/dist/index.js" \
       --set NODE_PATH "$libdir/node_modules"
     ln -s $out/bin/openclaw $out/bin/moltbot
