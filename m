From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 18 Aug 2025 21:07:35 +0000
Message-ID: <430490.rc2283471003@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2283471003
X-GitHub-Login: ElvishJerricco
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

> Systemd still takes priority

It's not a matter of priority. It's a matter of "what are we signing up for here?" The `finit` backend that this is designed for *doesn't exist*, at least not in-tree. I don't think nixpkgs should be a playground for APIs that we have no implementations of. And we're certainly not *going* to have an implementation of a finit backend without an alternate-init-system RFC being ratified for NixOS. As-is, this is dead code. And for whatever finit backend *could* exist out-of-tree, it is now beholden to whatever finit expressions nixpkgs upstream is shipping, rather than being able to define and evolve its own API independently.

We're also suggesting that nixpkgs is open for people to contribute services built for out-of-tree backends, which just exacerbates those problems. For instance, I really don't want someone coming along and contributing a package to nixpkgs along with a modular service that includes a nix-darwin implementation. I think the nix-darwin maintainers want the nix-darwin API to be solely within and downstream of nix-darwin, not upstream of it. Once people start contributing nix-darwin modules to nixpkgs, the lives of nix-darwin maintainers get a lot harder, as breaking changes now have to be coordinated with nixpkgs and users have to be sync'd up on that coordination.

So we're signing up for:

- Telling external backends what their API should look like, despite nixpkgs itself having no interest or investment in those implementations.
- Maintaining expressions that are not usable in-tree.
- Telling contributors that it's ok to create these problems for other systems like nix-darwin, system-manager, and home-manager that makes their maintainers' lives harder.

This should really be out-of-tree.
