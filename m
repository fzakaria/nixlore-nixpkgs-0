From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 20:09:29 +0000
Message-ID: <550609.rc3761340479@nixpkgs.nixlore.dev>
In-Reply-To: <550609.r4909788401@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.r4909788401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3761340479
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sh/shell_cmds/package.nix
> @@ -63,7 +63,7 @@ mkAppleDerivation {
>  
>    meta = {
>      description = "Darwin shell commands and the Almquist shell";
> -    license = [
> +    license = lib.licenses.AND [
>        lib.licenses.bsd2
>        lib.licenses.bsd3
>      ];

```suggestion
    license = lib.licenses.AND [
      lib.licenses.bsd2
      lib.licenses.bsd2WithViews
      lib.licenses.bsd3
      lib.licenses.bsdOriginalUC
    ];
```
Without going through all of them again, there are also programs that use `bsdOriginalUC` ([locate](https://github.com/apple-oss-distributions/shell_cmds/blob/298787009e5432c5e4c378a077f98267077e3495/locate/locate/locate.c#L1-L38)) and `bsd2WithViews` ([whereis](https://github.com/apple-oss-distributions/shell_cmds/blob/298787009e5432c5e4c378a077f98267077e3495/whereis/whereis.c#L1-L26)) (note that BSD-2-Clause-Views is the spiritual successor to BSD-2-Clause-FreeBSD, [per the SPDX](https://spdx.org/licenses/BSD-2-Clause-FreeBSD.html)).
