From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 12:03:32 +0000
Message-ID: <530006.rc3403191535@nixpkgs.nixlore.dev>
In-Reply-To: <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3403191535
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
> @@ -5,14 +5,15 @@
> [...]
> -        config.hardware.facter.report.system or null != null
> -        && !(options.nixpkgs.hostPlatform.readOnly or false)
> -      )
> -      {
> -        hostPlatform = lib.mkDefault config.hardware.facter.report.system;
> -      };
> +    let
> +      hasExplicitReport =

Why is this change necessary?
