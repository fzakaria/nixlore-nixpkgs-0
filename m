From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 17 Apr 2026 23:17:16 +0000
Message-ID: <507728.rc3103807387@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3103807387
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -97,17 +97,33 @@ lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ]
> [...]
> +      if isDistro then
> +        fetchurl { inherit (source.distro) url hash; }
> +      else
> +        fetchurl { inherit (source) url hash; };
> +
> +    moduleSrcs = lib.optionalAttrs isDistro (
> +      lib.mapAttrs (_: mod: fetchurl { inherit (mod) url hash; }) source.modules
> +    );

Alternatively, why not just inline this into the `isDistro` case? It's not used anywhere else.
