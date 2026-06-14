From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/run0: switch to run0-sudo-shim
Date: Sun, 14 Jun 2026 15:33:27 +0000
Message-ID: <531696.rc3409786203@nixpkgs.nixlore.dev>
In-Reply-To: <531696.patch.f52355045fd0@nixpkgs.nixlore.dev>
References: <531696@nixpkgs.nixlore.dev> <531696.patch.f52355045fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531696#discussion_r3409786203
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -47,6 +47,10 @@ in
> [...]
>      '';
>  
> -    environment.systemPackages = lib.optional cfg.enableSudoAlias sudoAlias;
> +    environment.systemPackages = lib.optional cfg.sudo-shim.enable cfg.sudo-shim.package;
> +  };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ zimward ];

good call, can you add me too?
