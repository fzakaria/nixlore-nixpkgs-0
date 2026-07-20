From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:43:43 +0000
Message-ID: <543446.rc3614003092@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3612908915@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3612908915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614003092
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nushell.nix b/nixos/tests/nushell.nix
> @@ -0,0 +1,43 @@
> [...]
> +        plugins = [ pkgs.nushellPlugins.formats ];
> +        shellAliases = {
> +          ll = "ls -l";
> +        };
> +      };
> +    };
> +
> +  testScript = ''

Yeah, this looks a lot better. I mostly care about tests being as minimal as necessary, and not asserting random things that are side effects but not the point of the code they test. You end up with high-maintenance test cases that just get in the way otherwise - and I've noticed far too few people actually review tests, especially since LLMs like generating these kinds of over-specified test cases.

Re test overloading, I'll let a committer judge that. I don't know how much the recent containerized test thing changed the game.
