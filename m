From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix darwin build
Date: Mon, 02 Feb 2026 12:48:42 +0000
Message-ID: <486275.patch.27110f76c877@nixpkgs.nixlore.dev>
In-Reply-To: <486275@nixpkgs.nixlore.dev>
References: <486275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486275/commits/27110f76c877531f80c145562d2b096a2ef943cc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
>     at Object.<anonymous> (/nix/var/nix/builds/nix-build-element-desktop-1.12.9.drv-0/b/source/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
>     at Module._compile (node:internal/modules/cjs/loader:1761:14)
>     at Object..js (node:internal/modules/cjs/loader:1893:10)
>     at Module.load (node:internal/modules/cjs/loader:1481:32)
>     at Module._load (node:internal/modules/cjs/loader:1300:12)
>     at TracingChannel.traceSync (node:diagnostics_channel:328:14)
>     at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
>     at Module.require (node:internal/modules/cjs/loader:1504:12)
>     at require (node:internal/modules/helpers:152:16)
>     at Object.<anonymous> (/nix/var/nix/builds/nix-build-element-desktop-1.12.9.drv-0/b/source/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
> error Command failed with exit code 1.
---
 pkgs/by-name/el/element-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 5cd9ff13ecae..e9d1ebe685f8 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -18,6 +18,7 @@
   asar,
   copyDesktopItems,
   darwin,
+  apple-sdk_26,
 }:
 
 let
@@ -47,6 +48,10 @@ stdenv.mkDerivation (
 
     env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
+    buildInputs = [
+      apple-sdk_26
+    ];
+
     nativeBuildInputs = [
       asar
       copyDesktopItems
