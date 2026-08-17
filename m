From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6ct: add kdeSupport patch
Date: Mon, 17 Aug 2026 10:38:06 +0000
Message-ID: <553358.c5314957626@nixpkgs.nixlore.dev>
In-Reply-To: <553358@nixpkgs.nixlore.dev>
References: <553358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553358#issuecomment-5314957626
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If u ask me I feel like we don't need to create an entirely new package for this, we could just implement it in the regular qt6ct package and disable it by default like so
```nix
{
  cmake,
  fetchFromGitLab,
  lib,
  stdenv,
  kdePackages,
  kdeSupport ? false,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "qt6ct";
  version = "0.11";

  src = fetchFromGitLab {
    domain = "www.opencode.net";
    owner = "trialuser";
    repo = "qt6ct";
    tag = finalAttrs.version;
    hash = "sha256-aQmqLpM0vogMsYaDS9OeKVI3N53uY4NBC4FF10hK8Uw=";
  };

  patches = lib.optionals kdeSupport [
    ./qt6ct-shenanigans.patch
  ];

  nativeBuildInputs = with kdePackages; [
    cmake
    qttools
    wrapQtAppsHook
  ]
  ++ (lib.optionals kdeSupport [
    kdePackages.extra-cmake-modules
  ])
  ;

  buildInputs = with kdePackages; [
    qtbase
    qtsvg
    qtwayland
  ]
  ++ (lib.optionals kdeSupport ( with kdePackages; [
    kcolorscheme
    kconfig
    kiconthemes
    qtdeclarative
  ]))
  ;

  cmakeFlags = [
    (lib.cmakeFeature "PLUGINDIR" "${placeholder "out"}/${kdePackages.qtbase.qtPluginPrefix}")
  ];

  meta = {
    description = "Qt6 Configuration Tool";
    homepage = "https://www.opencode.net/trialuser/qt6ct";
    platforms = lib.platforms.linux;
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [
      Flakebi
      Scrumplex
      ReStranger
    ];
    mainProgram = "qt6ct";
  };
})
```
kde support is off by default and can enabled by overriding for example: `kdePackages.qt6ct.override { kdeSupport = true; }`
