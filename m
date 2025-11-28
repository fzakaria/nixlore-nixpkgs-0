From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Fri, 28 Nov 2025 23:46:16 +0000
Message-ID: <464685.rc2572660324@nixpkgs.nixlore.dev>
In-Reply-To: <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev> <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#discussion_r2572660324
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -686,6 +687,24 @@ in
>        '';
>      };
> 
> +    boot.initrd.stage1Greeting = mkOption {
> +      type = types.str;
> +      default = "<<< ${config.system.nixos.distroName} Stage 1 >>>";
> +      defaultText = lib.literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 1 >>>"'';

```suggestion
      defaultText = literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 1 >>>"'';
```
Might as well, since this file uses `with lib;`.
