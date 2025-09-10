From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Wed, 10 Sep 2025 13:45:01 +0000
Message-ID: <437721.rc2336821504@nixpkgs.nixlore.dev>
In-Reply-To: <437721.rc2335730485@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev> <437721.rc2335730485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#discussion_r2336821504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2540,53 +2540,55 @@ with pkgs;
> [...]
> -    typing-booster = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix {
> -      typing-booster = ibus-engines.typing-booster-unwrapped;
> +      typing-booster = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix {
> +        typing-booster = ibus-engines.typing-booster-unwrapped;
> +      };
> +    }
> +    // lib.optionalAttrs config.allowAliases {
> +      kkc = throw "ibus-engines.kkc has been removed as it depending on libkkc which was removed"; # added 2025-08-28

Possibly reads better to me, too, yes.

The other throw (see other comment) uses `was depending`, so just commented on that oversight here, not on the grammatic per se.
