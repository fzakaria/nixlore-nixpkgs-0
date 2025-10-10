From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: winboat
Date: Fri, 10 Oct 2025 22:11:09 +0000
Message-ID: <440321.c3392461399@nixpkgs.nixlore.dev>
In-Reply-To: <440321@nixpkgs.nixlore.dev>
References: <440321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440321#issuecomment-3392461399
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked on getting this thing to build from source, and got the electron part to be build successfully by patching the package.json

```nix
{
  lib,
  go,
  fetchFromGitHub,
  electron,
  nodejs_24,
  buildNpmPackage,
  makeWrapper,
  makeDesktopItem,
  copyDesktopItems,
  usbutils,
  udev,
}:
buildNpmPackage (final: {
  pname = "winboat";
  version = "0.8.7";

  src = fetchFromGitHub {
    owner = "TibixDev";
    repo = "winboat";
    tag = "v${final.version}";
    hash = "sha256-30WzvdY8Zn4CAj76bbC0bevuTeOSfDo40FPWof/39Es=";
  };

  postPatch = ''
    substituteInPlace package.json \
      --replace-fail "main/main.js" "src/main/main.ts"

    substituteInPlace electron-builder.json \
      --replace-fail '["appimage", "deb", "rpm", "tar.gz"]' '["tar.gz"]'
  '';

  nativeBuildInputs = [
    makeWrapper
    copyDesktopItems
    # go
    electron
  ];

  buildInputs = [udev];

  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
  npmDepsHash = "sha256-nW+cGX4Y0Ndn1ubo4U3n8ZrjM5NkxIt4epB0AghPrNQ=";
  nodejs = nodejs_24;
  makeCacheWritable = true;

  buildPhase = ''
    node scripts/build.ts

    npm exec electron-builder --linux -- \
      --dir \
      -c.electronDist=${electron.dist} \
      -c.electronVersion=${electron.version} \
      -c.npmRebuild=false
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/winboat
    cp -r dist/linux-unpacked/* $out/share/winboat

    mkdir -p $out/share/icons/hicolor/256x256/apps
    cp icons/icon.png $out/share/icons/hicolor/256x256/apps/winboat.png

    mkdir -p $out/share/winboat/data
    cp dist/linux-unpacked/resources/data/usb.ids $out/share/winboat/data/usb.ids

    # probably not needed but left here as original drv had it
    mkdir -p $out/lib
    cp -r dist/linux-unpacked/resources/guest_server $out/lib/guest_server

    cp -r dist/linux-unpacked/resources/guest_server $out/share/winboat/guest_server

    makeWrapper ${electron}/bin/electron $out/bin/winboat \
      --add-flag "$out/share/winboat/resources/app.asar" \
      --suffix PATH : "${usbutils}/bin" \
      ''${gappsWrapperArgs[@]}

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "winboat";
      desktopName = "WinBoat";
      type = "Application";
      exec = "winboat %U";
      terminal = false;
      icon = "winboat";
      categories = ["Utility"];
    })
  ];

  meta = {
    mainProgram = "winboat";
    description = "Run Windows apps on Linux with seamless integration";
    license = lib.licenses.mit;
    platforms = ["x86_64-linux"];
  };
})
```

~~hopefully getting the the go package to build shouldn't be too hard.~~
looks like that is taken care of :D
