From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Wed, 30 Sep 2026 23:29:13 +0000
Message-ID: <566996.rc4150293529@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4150293529
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +
> +    runtimeDependencies = compatLibs64 ++ compatLibs32;
> +
> +    appendRunpaths = [
> +      "${addDriverRunpath.driverLink}/lib"
> +    ]
> +    ++ map (p: "${lib.getLib p}/lib") (runtimeLibs ++ runtimeLibs32)
> +    ++ map (p: "${p}/lib") (compatLibs64 ++ compatLibs32);

`appendRunpaths` adds `${lib.getLib p}/lib` for every runtime library, which covers `libpulse.so.0` but not `libpulsecommon.so.0`. PulseAudio installs the latter into a subdirectory, `${lib.getLib libpulseaudio}/lib/pulseaudio`, and upstream Wine adds that directory explicitly:

https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L288-L301


```suggestion
    appendRunpaths = [
      "${addDriverRunpath.driverLink}/lib"
      "${lib.getLib libpulseaudio}/lib/pulseaudio"
      "${pkgsi686Linux.libpulseaudio}/lib/pulseaudio"
    ]
    ++ map (p: "${lib.getLib p}/lib") (runtimeLibs ++ runtimeLibs32)
    ++ map (p: "${p}/lib") (compatLibs64 ++ compatLibs32);
```
