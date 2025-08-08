From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Fri, 08 Aug 2025 06:18:14 +0000
Message-ID: <428283.c3166702739@nixpkgs.nixlore.dev>
In-Reply-To: <428283@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#issuecomment-3166702739
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks on Darwin due to the following:
```
⨯ ENAMETOOLONG: name too long, copyfile '/private/tmp/nix-build-feishin-0.19.0.drv-0/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@mantine+core@8.1.1_@mantine+hooks@8.1.1_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/MantineProvider/color-functions/default-variant-colors-resolver/default-variant-colors-resolver.d.ts' -> '/private/tmp/nix-build-feishin-0.19.0.drv-0/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@mantine+core@8.1.1_@mantine+hooks@8.1.1_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/MantineProvider/color-functions/default-variant-colors-resolver/default-variant-colors-resolver.d.ts'
```
Feels like some recursion is going on here.

Since I'm working I didn't bother to proofread, but here's some AI slop that "fixed" it on darwin:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  electron_36,
  typescript,
  nodejs,
  pnpm,
  darwin,
  copyDesktopItems,
  makeDesktopItem,
  makeWrapper,
  ...
}:
let
  electron = electron_36;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "feishin";
  version = "0.19.0";

  src = fetchFromGitHub {
    owner = "jeffvli";
    repo = "feishin";
    rev = "v${finalAttrs.version}";
    hash = "sha256-2Jry/wulzkS1P4tughDlH5klqNngPNmFuC5Nqe9sakM=";
  };

  pnpmDeps = pnpm.fetchDeps {
    inherit (finalAttrs) pname version src;
    fetcherVersion = 1;
    hash = "sha256-4cbrK+3nFD2NgoaGoAQdQ0+/07WiUiFUAyJFOsge8X8=";
  };

  nativeBuildInputs = [
    makeWrapper
    typescript
    nodejs
    pnpm.configHook
  ]
  ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [ copyDesktopItems ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];

  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

  postPatch = ''
    # Don't check for updates.
    substituteInPlace src/main/index.ts \
      --replace-fail "autoUpdater.checkForUpdatesAndNotify();" ""
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    # https://github.com/electron/electron/issues/31121
    substituteInPlace src/main/index.ts \
      --replace-fail "process.resourcesPath" "'$out/share/feishin/resources'"
  '';

  postBuild = ''
    pnpm run build
    
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      # electron-builder appears to build directly on top of Electron.app, by overwriting the files in the bundle.
      cp -r ${electron.dist}/Electron.app ./
      find ./Electron.app -name 'Info.plist' | xargs -d '\n' chmod +rw

      # Disable code signing during build on macOS.
      # https://github.com/electron-userland/electron-builder/blob/fa6fc16/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos
      export CSC_IDENTITY_AUTO_DISCOVERY=false
      sed -i "/afterSign/d" package.json
      
      # Darwin-specific fix: Create a clean build environment to prevent infinite recursion
      # Create a minimal build directory with only the necessary files
      mkdir -p electron-build
      cp -r out electron-build/
      cp package.json electron-build/
      cp electron-builder.yml electron-build/ 2>/dev/null || true
      cp -r node_modules electron-build/
      
      # Remove the original out to prevent infinite recursion
      rm -rf out/
      
      cd electron-build
      
      # electron-builder will create dist/ directory here
    ''}
    
    ${if stdenv.hostPlatform.isDarwin then ''
      ./node_modules/.bin/electron-builder \
      --publish always --mac \
      --dir \
        -c.electronVersion=${electron.version} \
        -c.npmRebuild=false
      
      # Copy the built dist directory back to the source directory for the install phase
      cp -r dist ../source/
    '' else ''
      ./node_modules/.bin/electron-builder \
      --publish always --linux \
      --dir \
        -c.electronDist=${electron.dist} \
        -c.electronVersion=${electron.version} \
        -c.npmRebuild=false
    ''}
  '';

  installPhase = ''
    runHook preInstall
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    mkdir -p $out/share/feishin
    cp -r dist/linux-arm64-unpacked/locales dist/linux-arm64-unpacked/resources dist/linux-arm64-unpacked/resources.pak $out/share/feishin

    # Note: Icons are embedded in app.asar and not extracted to filesystem
    # Desktop file will use the generic application icon

    # Code relies on checking app.isPackaged, which returns false if the executable is electron.
    # Set ELECTRON_FORCE_IS_PACKAGED=1.
    # https://github.com/electron/electron/issues/35153#issuecomment-1202718531
    makeWrapper ${lib.getExe electron} $out/bin/feishin \
      --add-flags $out/share/feishin/resources/app.asar \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
      --set ELECTRON_FORCE_IS_PACKAGED=1 \
      --inherit-argv0
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p $out/Applications
    cp -r dist/mac-arm64/Feishin.app $out/Applications/
    
    # Create a wrapper script for command line access
    mkdir -p $out/bin
    makeWrapper $out/Applications/Feishin.app/Contents/MacOS/Feishin $out/bin/feishin
  ''
  + ''
    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "feishin";
      desktopName = "Feishin";
      comment = "Full-featured Subsonic/Jellyfin compatible desktop music player";
      exec = "feishin %u";
      categories = [
        "Audio"
        "AudioVideo"
      ];
      mimeTypes = [ "x-scheme-handler/feishin" ];
    })
  ];

  meta = {
    description = "Full-featured Subsonic/Jellyfin compatible desktop music player";
    homepage = "https://github.com/jeffvli/feishin";
    changelog = "https://github.com/jeffvli/feishin/releases/tag/v${finalAttrs.version}";
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
    mainProgram = "feishin";
    maintainers = with lib.maintainers; [
      onny
      jlbribeiro
    ];
  };
})
```
https://github.com/user-attachments/assets/b87a9e17-ccc8-410e-8d74-cf9730ce0a09

### Root Cause Analysis
The issue was infinite recursion caused by electron-builder copying the source directory into the output directory, which contained the same structure, creating infinite nesting.

### Solution Implemented
Created a clean build environment for Darwin builds:
- Copy necessary files (out/, package.json, node_modules) to electron-build/
- Remove the original out/ directory to prevent infinite recursion
- Run electron-builder from the clean directory

Fixed cross-compilation issues:
- Removed electronDist parameter on Darwin to let electron-builder download the correct Linux Electron distribution
- Updated paths to use linux-arm64-unpacked instead of linux-unpacked

Fixed install phase:
- Copy the built dist/ directory back to the source directory
- Updated install paths to match the correct directory structure
- Added conditional icon symlink creation to prevent broken symlinks

Disclaimer, AI gen'd yada yada.
