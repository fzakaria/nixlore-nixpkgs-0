From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Fri, 28 Nov 2025 23:59:29 +0000
Message-ID: <464685.rc2572665914@nixpkgs.nixlore.dev>
In-Reply-To: <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev> <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#discussion_r2572665914
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -686,6 +687,24 @@ in
> [...]
> +      default = "<<< ${config.system.nixos.distroName} Stage 1 >>>";
> +      defaultText = lib.literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 1 >>>"'';
> +      description = ''
> +        The greeting message displayed during NixOS stage 1 boot.
> +      '';
> +    };
> +
> +    boot.initrd.lustrateMessage = mkOption {

I'm not sure how useful this would be, was this put in because you'd like to use it or just so it's not necessary to pass `distroName` to stage 1?
