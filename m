From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 12:41:59 +0000
Message-ID: <507676.rc3051374779@nixpkgs.nixlore.dev>
In-Reply-To: <507676.patch.59267b7eceaa@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.patch.59267b7eceaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051374779
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -175,8 +175,10 @@ in
> [...]
>        let
>          hostnames = # Note: The FQDN (canonical hostname) has to come first:
> -          lib.optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
> -          ++ lib.optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
> +          lib.optional (
> +            (cfg.hostName or "") != "" && (cfg.domain or null) != null
> +          ) "${cfg.hostName}.${cfg.domain}"
> +          ++ lib.optional ((cfg.hostName or "") != "") cfg.hostName; # Then the hostname (without the domain)

Can you even build a functional system without network-interfaces.nix? It defines options like networking.hostName and hostId, I guess even systemd will fail to function without these.
