From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Thu, 23 Oct 2025 14:14:37 +0000
Message-ID: <451675.c3437266288@nixpkgs.nixlore.dev>
In-Reply-To: <451675@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#issuecomment-3437266288
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you seen vicinaehq/vicinae#245 by @bendi-github? This PR here seems to be derived from what is available upstream in `nix/vicinae.nix`, but that PR offers some major simplifications to the derivations. It's out of date, but I've adapted them to the latest version, and it _seems_ to build and run completely fine on my system (x86_64-linux). It might be worth adapting some of the simplifications here and seeing if they help? I've included a possible version below.

Adapted version of vicinae#245
```nix
{
  cmake,
  cmark-gfm,
  fetchFromGitHub,
  fetchNpmDeps,
  grpc-tools,
  kdePackages,
  lib,
  libqalculate,
  minizip,
  ninja,
  nodejs,
  npmHooks,
  pkg-config,
  protobuf,
  qt6,
  rapidfuzz-cpp,
  stdenv,
  wayland,
}:
stdenv.mkDerivation (
  finalAttrs:
  let
    apiDeps = fetchNpmDeps {
      src = "${finalAttrs.src}/typescript/api";
      hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
    };

    extensionManagerDeps = fetchNpmDeps {
      src = "${finalAttrs.src}/typescript/extension-manager";
      hash = "sha256-TCT7uZRZn4rsLA/z2yLeK5Bt4DJPmdSC4zkmuCxTtc8=";
    };
  in
  {
    pname = "vicinae";
    version = "0.15.3";

    src = fetchFromGitHub {
      owner = "vicinaehq";
      repo = "vicinae";
      tag = "v${finalAttrs.version}";
      hash = "sha256-wmlnRd5/imOkN2g3jiOH4hdblDH6XSrBS7KzOqRhPHc=";
    };

    cmakeFlags = [
      "-DVICINAE_GIT_TAG=v${finalAttrs.version}"
      "-DVICINAE_PROVENANCE=nix"
      "-DINSTALL_NODE_MODULES=OFF"
      "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
      "-DCMAKE_INSTALL_DATAROOTDIR=share"
      "-DCMAKE_INSTALL_BINDIR=bin"
      "-DCMAKE_INSTALL_LIBDIR=lib"
    ];

    nativeBuildInputs = [
      cmake
      ninja
      nodejs
      pkg-config
      protobuf
      qt6.wrapQtAppsHook
    ];

    buildInputs = [
      cmark-gfm
      grpc-tools
      kdePackages.layer-shell-qt
      kdePackages.qtkeychain
      libqalculate
      minizip
      nodejs
      protobuf
      qt6.qtbase
      qt6.qtsvg
      qt6.qtwayland
      rapidfuzz-cpp
      wayland
    ];

    postPatch = ''
      local postPatchHooks=()
      	source ${npmHooks.npmConfigHook}/nix-support/setup-hook
      	npmRoot=typescript/api npmDeps=${apiDeps} npmConfigHook
      	npmRoot=typescript/extension-manager npmDeps=${extensionManagerDeps} npmConfigHook
    '';

    postFixup = ''
      wrapProgram "$out/bin/vicinae" --prefix PATH : ${
        lib.makeBinPath [
          nodejs
          (placeholder "out")
        ]
      }
    '';

    meta = {
      description = "A focused launcher for your desktop — native, fast, extensible";
      homepage = "https://github.com/vicinaehq/vicinae";
      license = lib.licenses.gpl3Plus;
      mainProgram = "vicinae";
      maintainers = [ ];
      platforms = lib.platforms.linux;
    };
  }
)
```
(As a minor nicety, this also happens to build significantly faster (6m55s vs 17m34s on my machine) for reasons entirely unknown to me.)
