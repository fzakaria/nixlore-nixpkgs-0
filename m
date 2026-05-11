From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tonelib-zoom: Broken since removal of webkitgtk_4_0 and potential hint for fix
Date: Mon, 11 May 2026 01:11:46 +0000
Message-ID: <518899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518899
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Package tonelib-zoom is marked as broken since removal of webkitgtk_4_0 899fd8a26cb3974bdd63caed554e47c8858e20f7. Here is a shell.nix I successfully used to make it run. It is probably not optimal, nor maybe even good, but at least I was able to run it. Providing it as a workaround and hint for potential fix.

It uses webkitgtk_4_1 and forces the use of kdialog instead of zenity which seems to be broken (at least on my system...?).

Comments welcome, hoping to eventually get it integrated in the release tree.
```
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:

let
  lib = pkgs.lib;
  webkitgtk_4_1_lib = lib.getLib pkgs.webkitgtk_4_1;

  kdialogPkg =
    lib.attrByPath [ "kdePackages" "kdialog" ]
      pkgs.kdialog
      pkgs;

  tonelib-zoom-fixed = pkgs.stdenv.mkDerivation rec {
    pname = "tonelib-zoom";
    version = "4.3.1";

    src = pkgs.fetchurl {
      url = "https://tonelib.vip/download/0129/ToneLib-Zoom-amd64.deb";
      hash = "sha256-4q2vM0/q7o/FracnO2xxnr27opqfVQoN7fsqTD9Tr/c=";
    };

    nativeBuildInputs = with pkgs; [
      autoPatchelfHook
      dpkg
      wrapGAppsHook3
    ];

    buildInputs =
      [
        (lib.getLib pkgs.stdenv.cc.cc)
        pkgs.alsa-lib
        pkgs.freetype
        pkgs.libglvnd
        pkgs.fontconfig
        pkgs.gtk3
        pkgs.webkitgtk_4_1
      ]
      ++ runtimeDependencies;

    runtimeDependencies = map lib.getLib (with pkgs; [
      curl
      fontconfig
      libxcursor
      libxinerama
      libxrandr
      libxrender
      libjack2
      gtk3
      webkitgtk_4_1
    ]);

    unpackCmd = "dpkg -x $curSrc source";

    installPhase = ''
      runHook preInstall

      mkdir -p "$out"
      mv usr/* "$out/"

      substituteInPlace "$out/share/applications/ToneLib-Zoom.desktop" \
        --replace-fail /usr/ "$out/"

      mkdir -p "$out/lib/tonelib-zoom-webkitgtk-compat"

      ln -s "${webkitgtk_4_1_lib}/lib/libwebkit2gtk-4.1.so.0" \
        "$out/lib/tonelib-zoom-webkitgtk-compat/libwebkit2gtk-4.0.so.37"

      ln -s "${webkitgtk_4_1_lib}/lib/libjavascriptcoregtk-4.1.so.0" \
        "$out/lib/tonelib-zoom-webkitgtk-compat/libjavascriptcoregtk-4.0.so.18"

      runHook postInstall
    '';

    preFixup = ''
      addAutoPatchelfSearchPath "$out/lib/tonelib-zoom-webkitgtk-compat"

      # ToneLib/JUCE file dialogs on Linux use kdialog on KDE sessions,
      # otherwise zenity. The zenity path appears to be the broken one for
      # export/save dialogs, so force the kdialog path.
      gappsWrapperArgs+=(
        --prefix LD_LIBRARY_PATH : "$out/lib/tonelib-zoom-webkitgtk-compat"
        --prefix PATH : "${lib.makeBinPath [ kdialogPkg pkgs.which ]}"
        --set KDE_FULL_SESSION true
      )
    '';

    meta = {
      description = "ToneLib Zoom - change and save all the settings in your Zoom(r) guitar pedal";
      homepage = "https://tonelib.net/";
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
      license = lib.licenses.unfree;
      maintainers = [ ];
      platforms = [ "x86_64-linux" ];
      mainProgram = "ToneLib-Zoom";
    };
  };
in
pkgs.mkShell {
  packages = [
    tonelib-zoom-fixed
  ];

  shellHook = ''
    echo "ToneLib Zoom fixed package is on PATH."
    echo "Run: ToneLib-Zoom"
  '';
}
```
### Steps to reproduce

The package is marked as broken, nothing particular to do to reproduce.

### Expected behaviour

The package be installable and usable.

### Screenshots

Irrelevant.

### Relevant log output
```console
Irrelevant.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.85, NixOS, 25.11 (Xantusia), 25.11.10470.0c88e1f2bdb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/h8i996g5ql53vn9gimxp4gmiviiymf5p-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Edit: added reference to commit that removed support for webkitgtk_4_0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518899
