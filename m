From: "Vinfall" <Vinfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Fri, 01 May 2026 02:49:13 +0000
Message-ID: <512148.rc3171843046@nixpkgs.nixlore.dev>
In-Reply-To: <512148.patch.68b0d2b6c530@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev> <512148.patch.68b0d2b6c530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#discussion_r3171843046
X-GitHub-Login: Vinfall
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

Kind of misleading. vboxvideo kmod is deprecated upstream for linux-7.0+, see [7.2.8 changelog](https://www.virtualbox.org/wiki/Changelog-7.2). Currently it sounds like it's vbox's fault while it should be addressed in downstream package.
