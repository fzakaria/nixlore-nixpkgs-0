From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Thu, 09 Apr 2026 06:13:56 +0000
Message-ID: <507676.rc3055797101@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051374779@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051374779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3055797101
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

> How so? Could you elaborate on how this change increases the burden on other module maintainers more then other PRs that touch those modules?

As roberth noted, to keep the core modules working we have to enstablish a pattern: whenever a module needs to "consume" the value of another non-core module it has to specify its default value. This increases the maintenance burden in two ways: 

1. every time the default is changed, all dependent modules need to be updated.
2. maintainers need to be aware of the pattern to not introduce failures

> I am sorry if that came across as passive-agressive. That was not my intention

Ok, no problem. Let's forget about this.

> The VM test isn't very well hidden that PR ;)

I had actually seen your test, what I was thinking was that journald needs /etc/machine-id or it won't be able to persistently store the logs. But it's unrelated to `networking.hostId`, or rather it's `hostId` that is usually generated from /etc/machine-id, which systemd generates on its own.
