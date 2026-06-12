From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.4.0 -> 26.5.0
Date: Fri, 12 Jun 2026 17:08:50 +0000
Message-ID: <531079.c4693491975@nixpkgs.nixlore.dev>
In-Reply-To: <531079@nixpkgs.nixlore.dev>
References: <531079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531079#issuecomment-4693491975
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the updated version of Papra to build by reverting [this commit](https://github.com/papra-hq/papra/commit/b764d376dfb521e7792397f4299fa7f696a2ec57). I suspect the root cause is how the package handles pnpm workspaces, rather than the version bump of sharp itself.

Because that reverted commit unfortunately also downgrades sharp, currently it can't match upstream's pnpm version 11. When trying to update to pnpm v11, the build fails with:

```log
papra> sharp: Detected globally-installed libvips v8.18.2
papra> sharp: Building from source via node-gyp
papra> gyp info it worked if it ends with ok
papra> gyp info using node-gyp@12.3.0
papra> gyp info using node@26.3.0 | linux | x64
papra> gyp info find Python using Python version 3.13.13 found at "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3"
papra> 
papra> gyp http GET https://nodejs.org/download/release/v26.3.0/node-v26.3.0-headers.tar.gz
papra> gyp WARN install got an error, rolling back install
papra> gyp ERR! configure error
papra> gyp ERR! stack Error: getaddrinfo EAI_AGAIN nodejs.org
papra> gyp ERR! stack at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:121:26)
papra> gyp ERR! System Linux 7.0.10-cachyos-lto
papra> gyp ERR! command "/nix/store/8spcnffxayf4h9v8w075j01bxxgv5c8j-nodejs-slim-26.3.0/bin/node" "/nix/store/61kf73qjjdvii54pckzmgkryjlnap5ip-pnpm-11.5.2/libexec/pnpm/dist/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
papra> gyp ERR! cwd /build/source-patched/node_modules/sharp
papra> gyp ERR! node -v v26.3.0
papra> gyp ERR! node-gyp -v v12.3.0
papra> gyp ERR! $npm_package_name sharp
papra> gyp ERR! $npm_package_version 0.32.6
papra> gyp ERR! not ok
papra> [ELIFECYCLE] Command failed with exit code 1.
```

Git diff to update to pnpm version 11:

```diff
diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 8381c839af51..feb72235002c 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -7,7 +7,7 @@
   fetchpatch,
   fetchPnpmDeps,
   fetchFromGitHub,
-  pnpm_10,
+  pnpm_11,
   pnpmConfigHook,
   stdenv,
   lib,
@@ -17,7 +17,7 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_26; };
+  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
   nodejs = nodejs_26;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm;
     fetcherVersion = 3;
-    hash = "sha256-74brNy5HW+VZyPV8tne1JxT3ACusGlrIOBWxll3muE0=";
+    hash = "sha256-ap3BKzWb1Yp0tO8Up2oCddeiY2jtDea/QluaA3k7V6Y=";
     pnpmWorkspaces = [
       "@papra/app-client..."
       "@papra/app-server..."
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    pnpm config set inject-workspace-packages true
+    pnpm config set --location=project injectWorkspacePackages true
 
     pushd node_modules/sharp
     pnpm run install
