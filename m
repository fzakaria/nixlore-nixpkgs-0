From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Sun, 30 Nov 2025 05:56:32 +0000
Message-ID: <464685.rc2573450522@nixpkgs.nixlore.dev>
In-Reply-To: <464685.rc2572665914@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev> <464685.rc2572665914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#discussion_r2573450522
X-GitHub-Login: Titaniumtown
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

Not gonna lie, I don't know what this message even is! I just thought there's no use in having it not be an option as well.

But yes, not passing `distroName` is also a factor haha.
