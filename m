From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sat, 11 Jul 2026 15:26:20 +0000
Message-ID: <535695.rc3564471168@nixpkgs.nixlore.dev>
In-Reply-To: <535695.rc3564390701@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.rc3564390701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3564471168
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,53 @@ in
> [...]
> +        description = ''
> +          Command used for reloading in the underlying service manager to reload.
> +        '';
> +      };
>      };
> +
> +    notificationProtocol = mkOption {
> +      type = types.listOf (

constraining irrelevant degrees of freedom i think has relevance outside UI generation as well - aside from constraining duplication here, it would also make it invariant to the order that such items might be specified in. that aside, having separate options for the various options may help document them or separately set defaults for them as well.

the list of enum form, on the other hand, i think mostly has brevity of configuration going for it.
