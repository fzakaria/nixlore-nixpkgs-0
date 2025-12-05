From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Fri, 05 Dec 2025 19:20:16 +0000
Message-ID: <464685.rc2593727804@nixpkgs.nixlore.dev>
In-Reply-To: <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev> <464685.patch.3eb679206a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#discussion_r2593727804
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -87,6 +87,15 @@ in
>          '';
>        };
> 
> +      stage2Greeting = mkOption {
> +        type = types.str;
> +        default = "<<< ${config.system.nixos.distroName} Stage 2 >>>";
> +        defaultText = lib.literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 2 >>>"'';

```suggestion
        defaultText = literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 2 >>>"'';
```
Same as before, let's keep it consistent
