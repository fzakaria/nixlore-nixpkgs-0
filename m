From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: missing multilib support
Date: Sun, 26 Oct 2025 12:10:51 +0000
Message-ID: <448128.c3448464582@nixpkgs.nixlore.dev>
In-Reply-To: <448128@nixpkgs.nixlore.dev>
References: <448128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448128#issuecomment-3448464582
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make this work for my system by:

- Creating a `pkgs.symlinkJoin` from both 64 bit and 32 bit XRizer after overriding the package in the following way:
```nix
  xrizer-multilib =
    let
      pkg = inputs.nixpkgs-xr.packages.${pkgs.system}.xrizer;
    in
    pkgs.symlinkJoin {
      name = "xrizer-multilib";
      paths =
        let
          attrs = {
            postInstall = ''
              mkdir -p $out/lib/xrizer/$platformPath
              mv "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
            '';
          };
        in
        [
          (pkg.overrideAttrs attrs)
          ((pkgs.pkgsi686Linux.callPackage pkg.override { }).overrideAttrs attrs)
        ];
    };

}
```
- Creating a smaller WiVRn server library package, that can easily be compiled for 32 bit:
```nix
{
  lib,
  fetchFromGitHub,
  fetchFromGitLab,
  applyPatches,
  cmake,
  git,
  glslang,
  stdenv,
  boost,
  eigen,
  glm,
  libdrm,
  nlohmann_json,
  openxr-loader,
  udev,
  vulkan-headers,
  vulkan-loader,
  pkg-config,
  python3,
  absolute ? false,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "wivrn-server-lib";
  version = "25.9";

  src = fetchFromGitHub {
    owner = "wivrn";
    repo = "wivrn";
    rev = "v${finalAttrs.version}";
    hash = "sha256-XP0bpXgtira2QIlS0fNEteNP48WnEjBYFM1Xmt2sm5I=";
  };

  monado = applyPatches {
    src = fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "monado";
      repo = "monado";
      rev = "7a4018e2d89151e60e562fac79eba90ca7a328d8";
      hash = "sha256-DPIvJb23bK7SDjZr9mK0Wt6Zbo3Ari3Ar8TtPe5QgKY=";
    };

    postPatch = ''
      ${finalAttrs.src}/patches/apply.sh ${finalAttrs.src}/patches/monado/*
    '';
  };

  strictDeps = true;

  # Let's make sure our monado source revision matches what is used by WiVRn upstream
  postUnpack = ''
    ourMonadoRev="${finalAttrs.monado.src.rev}"
    theirMonadoRev=$(cat ${finalAttrs.src.name}/monado-rev)
    if [ ! "$theirMonadoRev" == "$ourMonadoRev" ]; then
      echo "Our Monado source revision doesn't match CMakeLists.txt." >&2
      echo "  theirs: $theirMonadoRev" >&2
      echo "    ours: $ourMonadoRev" >&2
      return 1
    fi
  '';

  nativeBuildInputs = [
    cmake
    git
    # glib
    glslang
    # librsvg
    pkg-config
    python3
  ];

  buildInputs = [
    boost
    eigen
    glm
    libdrm
    nlohmann_json
    openxr-loader
    udev
    vulkan-headers
    vulkan-loader
  ];

  cmakeFlags = [
    (lib.cmakeBool "WIVRN_BUILD_SERVER" false)
    (lib.cmakeBool "WIVRN_BUILD_WIVRNCTL" false)
    (lib.cmakeBool "WIVRN_BUILD_SERVER_LIBRARY" true)
    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
    (lib.cmakeFeature "WIVRN_OPENXR_MANIFEST_TYPE" (if absolute then "absolute" else "filename"))
    (lib.cmakeFeature "GIT_DESC" "v${finalAttrs.version}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONADO" "${finalAttrs.monado}")
  ];

  preFixup =
    if absolute then
      ""
    else
      ''
        mv $out/lib/wivrn/* $out/lib
        rm -r $out/lib/wivrn
      '';

  meta = {
    description = "WiVRn server library";
    platforms = lib.platforms.linux;
  };
})
```
- Using home manager to create `active_runtime.i686.json` inside `~/.config/openxr/1/` that points to the 32 bit server library.

I don't think this is a clean enough solution for anything upstream, but it may be a stepping stone for progress and something individuals can do by themselves to make it work.
