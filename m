From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 13:48:42 +0000
Message-ID: <507676.rc3051773193@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051374779@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051374779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051773193
X-GitHub-Login: roberth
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

As another example, isn't a container network namespace configured by the container runtime?
