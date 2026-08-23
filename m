From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Sun, 23 Aug 2026 13:48:01 +0000
Message-ID: <555612.rc3838659018@nixpkgs.nixlore.dev>
In-Reply-To: <555612.rc3838216870@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.rc3838216870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3838659018
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
> @@ -1,84 +1,73 @@
> [...]
> -      meta.maintainers = lib.teams.redis.members;
> -
> -      nodes = {
> -        machine =
> -          { lib, ... }:
> +in
> +{
> +  name = mkTestName package;

I left this as it was to prevent rebuilds. If we change it, the name changes and the derivation has changes. I can do this, but would prefer to do it in another PR!
