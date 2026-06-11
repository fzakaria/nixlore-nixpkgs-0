From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootspec: honor boot.kernel.enable
Date: Thu, 11 Jun 2026 14:19:45 +0000
Message-ID: <530717.rc3396659045@nixpkgs.nixlore.dev>
In-Reply-To: <530717.rc3396648139@nixpkgs.nixlore.dev>
References: <530717@nixpkgs.nixlore.dev> <530717.rc3396648139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530717#discussion_r3396659045
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -26,9 +26,11 @@ let
>              // {
>                "org.nixos.bootspec.v1" = {
>                  system = config.boot.kernelPackages.stdenv.hostPlatform.system;
> +                label = "${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernelPackages.kernel.modDirVersion})";

I spotted this, but I wasn't sure it's worth complicating the code here to accommodate what's already a very rare use case.
