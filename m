From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 18 Aug 2025 21:32:55 +0000
Message-ID: <430490.rc2283545084@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2283545084
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Restart = "always";
> +      };
> +    };
> +
> +  }
> +  // lib.optionalAttrs (options ? finit) {
> +
> +    finit.service = {

of course, as was i

consuming these services in different environments other than nixos is one *extremely* important part of modular services

we need some experience to see what works well, what doesn't 

if modular services aren't providing us the ability to run on platforms other than nixos then their value is diminished somewhat... we could have chosen *much* better solutions to have multiple instances of a systemd service in nixos rather than modular services

---

if you feel that we aren't fully understanding each other and there might be room for each of us to learn i would be happy to chat out of PR, just reach out if that is the case... but as i said before i feel fairly certain that we both have fairly simple opinions that are already understood by the other party
