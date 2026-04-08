From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 14:42:52 +0000
Message-ID: <507676.rc3052119751@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051374779@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051374779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3052119751
X-GitHub-Login: phaer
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

> but I don't think the general approach is great, particularly because it increases the burden on other module maintainers.

How so? Could you elaborate on how this change increases the burden on other module maintainers more then other PRs that touch those modules?

> If you don't like my feedback just say it and I'll stop reviewing, there's no need to be passive-aggressive.

I tried to communicate clear wishes and to ask you for clear technical feedback, I am sorry if that came across as passive-agressive. That was not my intention, as the sentence before the one you quoted selectively intended to highlight.

I poured considerable amounts of my free-time into this and am happy to add quite a bit more to address all the valuable feedback I am getting. I assume good intent and hope the same goes the other way round. So I would like to ask you to verify your "guesses" before assuming I am just shipping completely broken stuff here. The VM test isn't very well hidden that PR ;)
