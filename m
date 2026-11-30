From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Mon, 30 Nov 2026 21:44:52 +0000
Message-ID: <539798.c7292838943@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-7292838943
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So your have to rebuild the system just to switch to another SDK version? Or what did you mean?

Well, you can use a `shell.nix` with `nix-shell`, or a `devShell` with `nix develop` (if you prefer flakes).
I don't install e.g. dotnet globally at all.

This is similar to what I do:
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  dotnetPkg = pkgs.dotnet-sdk_10;
  # dotnetPkg = with pkgs.dotnetCorePackages; combinePackages [
  #   sdk_10_0
  #   sdk_9_0
  #   sdk_8_0
  # ];

  godot = pkgs.godotPackages_4_7.godot-mono.overrideAttrs (old: {
    dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0-source;
    dotnet-sdk_alt = pkgs.dotnetCorePackages.sdk_10_0-source;
  });
in
pkgs.mkShell {
  packages = with pkgs; [
    dotnetPkg
    csharprepl
    tracy
    godot
  ];

  env = {
    DOTNET_ROOT = "${dotnetPkg}/share/dotnet";
    TRACY_PATH = pkgs.lib.getExe pkgs.tracy;

    DOTNET_CLI_TELEMETRY_OPTOUT = "1";
    DOTNET_NOLOGO = "1";
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1";
  };

  shellHook = ''
    export NUGET_PACKAGES="$PWD/.nuget"
    mkdir -p "$NUGET_PACKAGES"
  '';
}
```
---

I'm not sure how I feel about `godot-mono` breaking if no `dotnet` version is installed; generally packages are self-contained.
I think a good middleground could be making it easier to override the package.

In any case, I rebuild my system many times daily, so I'm fine with it as-is.
