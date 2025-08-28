From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Thu, 28 Aug 2025 19:46:43 +0000
Message-ID: <437972.rc2308382288@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2308311921@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2308311921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2308382288
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1195,11 +1196,21 @@ let
> [...]
> +                  _file = file;
> +                  config = value args;
> +                }
> +              else if builtins.isPath value && onlyDefinesConfig then
> +                args: {
> +                  _file = file;
> +                  config = import value args;
> +                }

Solved it, but I'd be grateful if someone could explain why it worked that way.
