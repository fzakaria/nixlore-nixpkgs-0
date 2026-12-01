From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Tue, 01 Dec 2026 22:27:17 +0000
Message-ID: <539798.c7327877365@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-7327877365
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that #563053 is in, does anyone have any thoughts on using it to work around this problem?

If I understand it correctly, it does solve this by making the wrapped dotnet optional through `useDotnetFromEnv`.

## Option A: Use the Environment's Dotnet

E.g. for a `shell.nix` / `devShell`.

```nix
let
  dotnetPkg = pkgs.dotnet-sdk_10; # or use combinePackages
  
  godot-mono' = pkgs.godotPackages_4_7.godot-mono.override {
    useDotnetFromEnv = true;
  };
in pkgs.mkShell {
  packages = with pkgs; [
    dotnetPkg # must be on PATH
    godot-mono'
  ];

  env = {
    DOTNET_ROOT = "${dotnetPkg}/share/dotnet";
  };

  shellHook = ''
    export NUGET_PACKAGES="$PWD/.nuget"
    mkdir -p "$NUGET_PACKAGES"
  '';
}
```

## Option B: Use the Bundled Dotnet

E.g. system-wide install, and optionally override the dotnet version.

```nix
let
  godot-mono' = pkgs.godotPackages_4_7.godot-mono.overrideAttrs (old: {
    dotnet-sdk = pkgs.dotnet-sdk_10;
  })
in
  home.packages = [ godot-mono' ];
```
