From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Sun, 22 Mar 2026 12:08:04 +0000
Message-ID: <498931.rc2971447561@nixpkgs.nixlore.dev>
In-Reply-To: <498931.rc2930350279@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev> <498931.rc2930350279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#discussion_r2971447561
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -219,11 +218,13 @@ lib.makeOverridable (
>              ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
>              $makeFlags
>  
> +        kernelConfigPath="$buildRoot/kernel-config"
> +        echo -n "$kernelConfig" > "$kernelConfigPath"

Followup on this: using `printf "%s"` instead of `echo -n` should also allow this to work without `toFile`: `printf` is a shell builtin and avoids the "argument list too long" problems. I switched it around during my testing which explains why I /thought/ this was safe.

E.g.
```
let
  pkgs = import <nixpkgs> { };
  text = builtins.readFile ./1000mb.txt;
in
pkgs.runCommand "large-file" {
  __structuredAttrs = true;
  inherit text;
} ''
  printf "%s" "$text" > $out
''
```
works, but it doesn't with `echo -n`, and/or if `__structuredAttrs` is not enabled (because then the large string is passed to the builder itself as an argument).
