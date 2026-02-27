From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: rewrite using yarn{Config,Build}Hooks
Date: Fri, 27 Feb 2026 09:20:27 +0000
Message-ID: <493048.rc2863356245@nixpkgs.nixlore.dev>
In-Reply-To: <493048.patch.939e1b8f6535@nixpkgs.nixlore.dev>
References: <493048@nixpkgs.nixlore.dev> <493048.patch.939e1b8f6535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2863356245
X-GitHub-Login: pacien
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

Are those sqlite native bindings still built without this?

All the failing tests seem to be related to DB interactions
(https://github.com/NixOS/nixpkgs/pull/493048#discussion_r2854724233).
