From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 18 Aug 2025 22:15:40 +0000
Message-ID: <430490.rc2283616076@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2283616076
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

> Isn't it possible for modular services to be expanded on downstream?

in this scenario why does downstream even bother importing the service? nothing is gained, downstream should have simply implemented the entire service themselves

> If not, then yea we have a major problem with the design of modular services.

it sounds to me that you are fundamentally opposed to modular services. if there is a consensus that modular services shouldn't include things like what we have here then i will gladly join you in lobbying to remove this experimental feature from nixos... i believe without external support like we have here that modular services are a problem for nixos


---

how can we move forward? Robert is a very busy guy and there is no rush to remove this... let's be patient, wait to hear back from him and then make some decisions from there

thanks for the discussion 👍
