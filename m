From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoclaw: drop
Date: Mon, 09 Nov 2026 19:06:08 +0000
Message-ID: <585646.patch.8046e28dd90e@nixpkgs.nixlore.dev>
In-Reply-To: <585646@nixpkgs.nixlore.dev>
References: <585646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585646/commits/8046e28dd90e42d707c99f177637d03f203c35d8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoclaw/frontend.nix | 48 -----------------
 pkgs/by-name/pi/picoclaw/package.nix  | 78 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 3 files changed, 1 insertion(+), 126 deletions(-)
 delete mode 100644 pkgs/by-name/pi/picoclaw/frontend.nix
 delete mode 100644 pkgs/by-name/pi/picoclaw/package.nix

diff --git a/pkgs/by-name/pi/picoclaw/frontend.nix b/pkgs/by-name/pi/picoclaw/frontend.nix
deleted file mode 100644
index f202d17d1d18..000000000000
--- a/pkgs/by-name/pi/picoclaw/frontend.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  picoclaw,
-
-  fetchPnpmDeps,
-  nodejs,
-  pnpmConfigHook,
-  pnpm_10,
-}:
-let
-  pnpm = pnpm_10;
-in
-buildNpmPackage (finalAttrs: {
-  pname = "picoclaw-launcher-frontend";
-  inherit (picoclaw) src version;
-
-  sourceRoot = "${finalAttrs.src.name}/web/frontend";
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm
-  ];
-
-  npmDeps = null;
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-    inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-ECZBq/miLE9dkEOx8e8WI68tI0HBb+iFVeztwMVeeKw=";
-  };
-  npmConfigHook = pnpmConfigHook;
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r dist $out
-
-    runHook postInstall
-  '';
-
-  meta = lib.removeAttrs picoclaw.meta [ "mainProgram" ];
-})
diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
deleted file mode 100644
index 104b1d2093d4..000000000000
--- a/pkgs/by-name/pi/picoclaw/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  callPackage,
-  fetchFromGitHub,
-  olm,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "picoclaw";
-  version = "0.2.9";
-
-  src = fetchFromGitHub {
-    owner = "sipeed";
-    repo = "picoclaw";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-oMees7EKANS5dkMHIqAHfGcumrNMtTEEA+dmpl8/dLE=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-LjTLLeK2M8W34z1M11wKuBAoDI6ciCG3f4FRWAre/sY=";
-
-  buildInputs = [ olm ];
-
-  preBuild = ''
-    rm -rf web/backend/dist
-    cp -r ${finalAttrs.passthru.frontend} web/backend/dist
-
-    go generate ./...
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/sipeed/picoclaw/pkg/config.Version=${finalAttrs.version}"
-  ];
-
-  postInstall = ''
-    ln -sf $out/bin/{backend,picoclaw-launcher}
-    install -Dm644 web/picoclaw-launcher.png -t $out/share/icons/hicolor/256x256/apps
-    install -Dm444 web/picoclaw-launcher.desktop -t $out/share/applications
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-
-  checkFlags =
-    let
-      skippedTests = [
-        "TestGetVersion"
-        "TestCodexCliProvider_MockCLI_Success"
-        "TestCodexCliProvider_MockCLI_Error"
-        "TestCodexCliProvider_MockCLI_WithModel"
-        "TestGatewayStopRefusesNonGatewayAttachedProcess"
-        "TestGatewayStatusIgnoresAndRemovesPidFileForNonGatewayProcess"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru = {
-    frontend = callPackage ./frontend.nix { picoclaw = finalAttrs.finalPackage; };
-    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
-  };
-
-  meta = {
-    description = "Tiny, Fast, and Deployable anywhere - automate the mundane, unleash your creativity";
-    homepage = "https://github.com/sipeed/picoclaw";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      manfredmacx
-      drupol
-    ];
-    mainProgram = "picoclaw";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7020674e8b44..b81bd4f3ed60 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2172,6 +2172,7 @@ mapAliases {
   php82Extensions = throw "php82 is EOL"; # Added 2026-10-18
   php82Packages = throw "php82 is EOL"; # Added 2026-10-18
   pianotrans = throw "'pianotrans' has been removed because its dependency 'piano-transcription-inference' was unmaintained"; # Added 2026-08-13
+  picoclaw = throw "'picoclaw' has been removed, it is depending on unmaintained and insecure library 'olm'"; # Added 2026-11-09
   picom-next = throw "'picom-next' has been renamed to/replaced by 'picom'"; # Converted to throw 2025-10-27
   pidgin = throw "'pidgin' has been removed, as it relies on gtk2 libraries"; # Added 2026-10-24
   pidgin-carbons = throw "'pidgin-carbons' has been renamed to/replaced by 'pidginPackages.pidgin-carbons'"; # Converted to throw 2025-10-27
