From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: rewrite using yarn{Config,Build}Hooks
Date: Mon, 02 Mar 2026 14:03:21 +0000
Message-ID: <493048.rc2872634210@nixpkgs.nixlore.dev>
In-Reply-To: <493048.rc2863356245@nixpkgs.nixlore.dev>
References: <493048@nixpkgs.nixlore.dev> <493048.rc2863356245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2872634210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-discord/package.nix b/pkgs/by-name/ma/matrix-appservice-discord/package.nix
> @@ -1,74 +1,97 @@
> [...]
> -        # build native sqlite bindings
> -        npm run build-release --offline --nodedir="${nodeSources}"
> -        find build -type f -exec \
> -          ${removeReferencesTo}/bin/remove-references-to \
> -          -t "${nodeSources}" {} \;
> -      '';
> -    };
> -  };

> Are those sqlite native bindings still built without this?
> 
> All the failing tests seem to be related to DB interactions ([#493048 (comment)](https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2854724233)).

You were right! It wasn't hard to imitate what I deleted with the new yarn hooks etc, and it fixed the tests too :).
