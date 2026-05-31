From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Sun, 31 May 2026 16:22:19 +0000
Message-ID: <486572.rc3330554953@nixpkgs.nixlore.dev>
In-Reply-To: <486572.patch.48d00af90d70@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.patch.48d00af90d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3330554953
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1575,6 +1580,12 @@ let
>          # > round to working out why.  The workaround is to build it in[…].
>          # > (It won't do any harm on non-Mac systems.)
>          I2C_POWERMAC = yes;
> +      }
> +      // lib.optionalAttrs (stdenv.hostPlatform.isPower) {

[nit; not blocking]


```suggestion
      // lib.optionalAttrs stdenv.hostPlatform.isPower {
```
