From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daed: drop
Date: Thu, 24 Sep 2026 12:57:56 +0000
Message-ID: <566501.patch.d33948c309ca@nixpkgs.nixlore.dev>
In-Reply-To: <566501@nixpkgs.nixlore.dev>
References: <566501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566501/commits/d33948c309ca19d2843ea7320ed125d98414b84c
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daed/package.nix | 132 -------------------------------
 pkgs/top-level/aliases.nix       |   1 +
 2 files changed, 1 insertion(+), 132 deletions(-)
 delete mode 100644 pkgs/by-name/da/daed/package.nix

diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
deleted file mode 100644
index 823c19ca7602..000000000000
--- a/pkgs/by-name/da/daed/package.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  pnpm_10,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nodejs,
-  stdenvNoCC,
-  clang,
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  _experimental-update-script-combinators,
-  nix-update-script,
-}:
-let
-  pnpm = pnpm_10;
-in
-buildGoModule (finalAttrs: {
-  pname = "daed";
-  version = "1.27.0";
-  src = fetchFromGitHub {
-    owner = "daeuniverse";
-    repo = "daed";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-CvxCDdOLsdSlFfmoR+C1IUt9HvkAV5JsWGI94DLXB+U=";
-    fetchSubmodules = true;
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/wing";
-
-  web = stdenvNoCC.mkDerivation {
-    inherit (finalAttrs) pname version src;
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        ;
-      inherit pnpm;
-      fetcherVersion = 3;
-      hash = "sha256-2g/M+4XI1EM+c7W82qyfH8C7sX+Y0QACiSpn65Vei4g=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm
-    ];
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -R apps/web/dist/* $out
-
-      runHook postInstall
-    '';
-  };
-
-  vendorHash = "sha256-l7jgMvrbpOY2+cvnc0e5cvSgKVm4GcWC+bPbff+PE80=";
-  proxyVendor = true;
-
-  nativeBuildInputs = [ clang ];
-
-  hardeningDisable = [ "zerocallusedregs" ];
-
-  prePatch = ''
-    substituteInPlace Makefile \
-      --replace-fail /bin/bash /bin/sh
-
-    # ${finalAttrs.web} does not have write permission
-    mkdir dist
-    cp -r ${finalAttrs.web}/* dist
-    chmod -R 755 dist
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    make CFLAGS="-D__REMOVE_BPF_PRINTK -fno-stack-protector -Wno-unused-command-line-argument" \
-      NOSTRIP=y \
-      WEB_DIST=dist \
-      AppName=daed \
-      VERSION=${finalAttrs.version} \
-      OUTPUT=$out/bin/daed \
-      bundle
-
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    install -Dm444 $src/install/daed.service -t $out/lib/systemd/system
-    substituteInPlace $out/lib/systemd/system/daed.service \
-      --replace-fail /usr/bin $out/bin
-  '';
-
-  passthru = {
-    inherit (finalAttrs) web;
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script {
-        attrPath = "daed.web";
-        extraArgs = [ "--use-github-releases" ];
-      })
-      (nix-update-script {
-        extraArgs = [ "--version=skip" ];
-      })
-    ];
-  };
-
-  meta = {
-    description = "Modern dashboard with dae";
-    homepage = "https://github.com/daeuniverse/daed";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      oluceps
-      ccicnce113424
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "daed";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 13553fae41b5..b72a4d3826af 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -673,6 +673,7 @@ mapAliases {
   cwe-client-cli = throw "cwe-client-cli has been removed because it is archived and has unclear licensing"; # Added 2026-01-10
   cwiid = throw "'cwiid' was removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-22
   cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
+  daed = throw "daed has been removed, as it has been unmaintained and archived upstream"; # Added 2026-09-24
   dale = throw "dale has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   daq = throw "'daq' has been removed as it is unmaintained and broken. Snort2 has also been removed, which depended on this"; # Added 2025-05-21
   darkly-qt5 = throw "'darkly-qt' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
