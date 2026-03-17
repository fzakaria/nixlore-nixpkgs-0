From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Tue, 17 Mar 2026 09:00:57 +0000
Message-ID: <500388.rc2945297108@nixpkgs.nixlore.dev>
In-Reply-To: <500388.patch.abd4cb9ecfa0@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.patch.abd4cb9ecfa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2945297108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -392,6 +400,15 @@ in
> [...]
> +
> +    assertions = [
> +      {
> +        assertion = cfg.openFirewall -> cfg.settings ? server.port;
> +        message = "services.searx.settings.server.port must be set when openFirewall is enabled.";
> +      }
> +    ];
>    };

I would also move the assertions just after the `config = mkIf cfg.enable {` (line 254)
