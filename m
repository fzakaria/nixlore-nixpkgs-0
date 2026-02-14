From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: add darwin support
Date: Sat, 14 Feb 2026 10:23:57 +0000
Message-ID: <469953.rc2807319416@nixpkgs.nixlore.dev>
In-Reply-To: <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
References: <469953@nixpkgs.nixlore.dev> <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469953#discussion_r2807319416
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -78,22 +83,28 @@ buildDotnetModule (finalAttrs: {
> [...]
>    dotnet-sdk = dotnetCorePackages.sdk_8_0;
>    dotnet-runtime = dotnetCorePackages.runtime_8_0;
> -  dotnetFlags =
> -    lib.optionals stdenv.hostPlatform.isx86_64 [ "-p:Runtimeidentifier=linux-x64" ]
> -    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "-p:Runtimeidentifier=linux-arm64" ];
> +  dotnetFlags = "-p:Runtimeidentifier=${if stdenv.hostPlatform.isLinux then "linux" else "osx"}-${
> +    if stdenv.hostPlatform.isx86_64 then "x64" else "arm64"
> +  }";

```suggestion
  dotnetFlags = [
    "-p:RuntimeIdentifier=${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}"
  ];
```
