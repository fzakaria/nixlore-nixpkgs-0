From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 14:59:13 +0000
Message-ID: <430490.rc2254621123@nixpkgs.nixlore.dev>
In-Reply-To: <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254621123
X-GitHub-Login: Ma27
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

Disclaimer: I think trying modular services out is a good thing and I applaud the effort.

That being said, it must be clear that "highly experimental" means for me as a maintainer that the only guarantee I can give is that this expression stays syntactically valid. I'm not saying this to be mean or because I intend to break this, but because I'd like to make the implications of that statement explicit.

But what I'm actually trying to get at here: on what basis are we adding support for another init system?
https://github.com/NixOS/rfcs/pull/163 was never ratified. I'm OK with the experimentation here, but I do have major reservations about supporting another init system in NixOS. Yes, this is experimental and all, but let's be honest, we have a history at making experimental stuff load-bearing (*couch* flakes) and I'm a little afraid that if this gets stabilized, we also add another init system (which in turn makes it harder for me to write modules that use all the features systemd has to offer because somebody wants support for another init system).
