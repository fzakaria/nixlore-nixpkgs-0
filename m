From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: make sshd pass GIT_PROTOCOL only to forgejo user
Date: Sat, 10 Oct 2026 22:55:56 +0000
Message-ID: <572311.rc4239500652@nixpkgs.nixlore.dev>
In-Reply-To: <572311.rc4238859374@nixpkgs.nixlore.dev>
References: <572311@nixpkgs.nixlore.dev> <572311.rc4238859374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572311#discussion_r4239500652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -801,9 +801,10 @@ in
> [...]
>      };
>  
> -    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) [
> -      "GIT_PROTOCOL"
> -    ];
> +    services.openssh.extraConfig = mkIf (!cfg.settings.server.START_SSH_SERVER or false) ''
> +      Match User ${cfg.user}
> +        AcceptEnv GIT_PROTOCOL

> At which point I am not sure if this is really worth doing at all. To me this feels more fragile than the status quo.

I don't think we should be setting a global `AcceptEnv`.
The only disadvantage of this solution I see is that it doesn't extend a potential global `AcceptEnv`. But since ssh'ing into the forgejo user is only used for got operations that should be fine.
