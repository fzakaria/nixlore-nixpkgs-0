From: "hiracat" <hiracat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Wed, 05 Aug 2026 21:28:49 +0000
Message-ID: <549201.c5197567804@nixpkgs.nixlore.dev>
In-Reply-To: <549201@nixpkgs.nixlore.dev>
References: <549201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549201#issuecomment-5197567804
X-GitHub-Login: hiracat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone doesnt want to wait for hyprland to update, this overlay fixed it for me.
```nix
let
  glazeSrc = pkgs.fetchFromGitHub {
    owner = "stephenberry";
    repo = "glaze";
    rev = "v7.2.0";
    hash = "sha256-f3NVRi3SXKo42hn0WCw7JsOK3EkdOVJIcuzhPorKjFY=";
  };
in

{
  nixpkgs.overlays = [
    (final: prev: {
      hyprland = prev.hyprland.overrideAttrs (old: {
        cmakeFlags = (old.cmakeFlags or [ ]) ++ [
          "-DFETCHCONTENT_SOURCE_DIR_GLAZE=${glazeSrc}"
          "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
        ];
        postPatch = (old.postPatch or "") + ''
          substituteInPlace CMakeLists.txt \
            --replace-fail 'find_package(glaze 7...<8 QUIET)' 'find_package(glaze QUIET)'
        '';
      });
    })
  ];
}
```
