From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Sat, 02 May 2026 01:18:42 +0000
Message-ID: <512148.rc3175777722@nixpkgs.nixlore.dev>
In-Reply-To: <512148.rc3171843046@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.rc3171843046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3175777722
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/virtualbox.nix b/nixos/modules/hardware/video/virtualbox.nix
> @@ -4,7 +4,19 @@ let
> [...]
> -    kernelPackages.virtualboxGuestAdditions
> -  ];
> +  config = lib.mkIf (lib.elem "virtualbox" videoDrivers) {
> +    assertions = [
> +      {
> +        assertion = lib.versionOlder kernelPackages.kernel.version "7.0";
> +        message = ''
> +          The `virtualbox` video driver provided by VirtualBox Guest Additions is not supported on Linux Kernel 7.0 and later.


> I'm not suggesting nixpkgs should revert the deprecation, just saying that sentence could be rephrased into something like `The virtualbox video driver provided by VirtualBox Guest Additions has been deprecated upstream for Linux kernel 7.0+`.

Okay, that sounds good. I'll take care of it tomorrow!
