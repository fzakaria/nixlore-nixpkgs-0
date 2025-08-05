From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 15:11:04 +0000
Message-ID: <430490.rc2254652287@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254652287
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

part of the "highly experimental" nature of this is that we spread out and see what works and what doesn't, learn the lessons we need to learn, and refine

a large perceived and important promise of modular services was that they could be service manager agnostic - so we need to push ahead here



> on what basis are we adding support for another init system?

i'd like to emphasize again... on purely an experimental basis. merge this PR and then revert it immediately after. break support for any part of this service you see fit. then fix it - or don't. these expressions can be moved out of tree at any point and that is fine... but there is value in having them in tree so we can learn from them, what works, what doesn't, etc... this is especially true for supporting alternative service managers - the exact problems you mention about "use all the features" is so useful for us to learn here. so yes, utilize all the features of `systemd` that you can in this module and let's see what we learn about modular services in the meantime
