From: "dynnian" <dynnian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Fri, 12 Dec 2025 18:21:09 +0000
Message-ID: <464575.c3647629308@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3647629308
X-GitHub-Login: dynnian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this:
```
  dotnet = with pkgs.dotnetCorePackages; combinePackages [
    sdk_9_0
    sdk_10_0
    runtime_9_0
    runtime_10_0
    aspnetcore_9_0
    aspnetcore_10_0
  ];
  csharpLsFixed = pkgs.writeShellScriptBin "csharp-ls" ''
    export DOTNET_ROOT="${dotnet}/share/dotnet"
    export DOTNET_ROOT_X64="$DOTNET_ROOT"
    export DOTNET_MULTILEVEL_LOOKUP=0
    exec "${pkgs.csharp-ls}/lib/csharp-ls/csharp-ls" "$@"
  '';
```
And adding both dotnet and csharpLsFixed to home manager's home.packages fixed csharp-ls for me. Got help from GPT ngl, but works for now.

My home manager module to install dotnet globally
```
{ pkgs, lib, ... }:
let
  dotnet = with pkgs.dotnetCorePackages; combinePackages [
    # SDKs
    sdk_9_0
    sdk_10_0

    # Runtimes
    runtime_9_0
    runtime_10_0

    # ASP.NET Core runtimes
    aspnetcore_9_0
    aspnetcore_10_0
  ];
  csharpLsFixed = pkgs.writeShellScriptBin "csharp-ls" ''
    export DOTNET_ROOT="${dotnet}/share/dotnet"
    export DOTNET_ROOT_X64="$DOTNET_ROOT"
    export DOTNET_MULTILEVEL_LOOKUP=0
    exec "${pkgs.csharp-ls}/lib/csharp-ls/csharp-ls" "$@"
  '';
in {
  home.packages = with pkgs; [
    dotnet
    dotnetPackages.Nuget
    mono
    csharpier
    csharpLsFixed
    csharprepl
    jetbrains.rider
  ];

  home.sessionVariables = {
    # Helps Rider / tooling that expects DOTNET_ROOT
    DOTNET_ROOT = "${dotnet}/share/dotnet";
    DOTNET_ROOT_X64 = "$DOTNET_ROOT";

    # Recommended on NixOS to avoid “multi-level” probing / weirdness
    DOTNET_MULTILEVEL_LOOKUP = "0";

    # Writable locations (dotnet tends to assume these)
    DOTNET_CLI_HOME = "$HOME/.dotnet";
    NUGET_PACKAGES  = "$HOME/.nuget/packages";

    # Optional niceties
    DOTNET_NOLOGO = "1";
    DOTNET_CLI_TELEMETRY_OPTOUT = "1";
  };

  home.activation.ensureDotnetDirs =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p \
        "$HOME/.dotnet" \
        "$HOME/.nuget/packages" \
        "$HOME/.nuget/NuGet" \
        "$HOME/.local/share/NuGet"
    '';
}
```
