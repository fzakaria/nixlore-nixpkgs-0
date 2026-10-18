From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: switch to kernel-bound systemd by default
Date: Sun, 18 Oct 2026 03:37:45 +0000
Message-ID: <569868.rc4305589158@nixpkgs.nixlore.dev>
In-Reply-To: <569868.patch.2e6d0f31866c@nixpkgs.nixlore.dev>
References: <569868@nixpkgs.nixlore.dev> <569868.patch.2e6d0f31866c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569868#discussion_r4305589158
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -259,7 +267,17 @@ in
>  
>    options.systemd = {
>  
> -    package = mkPackageOption pkgs "systemd" { };
> +    package = mkOption {
> +      type = types.package;
> +      default = config.boot.kernelPackages.systemd or pkgs.systemd;

https://hydra.nixos.org/eval/1830348?filter=.systemd&compare=1830315&full=#tabs-now-fail

kernelPackages.systemd is failing on 6.1 and 6.6, not sure if that is worth trying to fix or if you just want to guard this on >= 6.12?
