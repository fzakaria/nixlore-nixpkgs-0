From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Fri, 27 Feb 2026 20:40:08 +0000
Message-ID: <445715.rc2866123244@nixpkgs.nixlore.dev>
In-Reply-To: <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2866123244
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -316,10 +343,18 @@ in
> [...]
>        description = "Murmur Chat Service";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      after = [
> +        "network.target"
> +      ]
> +      ++ lib.optional (cfg.tls.useACMEHost != null) "acme-${cfg.tls.useACMEHost}.service";
> +      wants = lib.optional (cfg.tls.useACMEHost != null) "acme-${cfg.tls.useACMEHost}.service";

mkIf
