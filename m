From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Sun, 23 Aug 2026 09:53:50 +0000
Message-ID: <555612.rc3838216870@nixpkgs.nixlore.dev>
In-Reply-To: <555612.patch.0ccb58b2d953@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.patch.0ccb58b2d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3838216870
X-GitHub-Login: Hythera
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

```suggestion
  name = package.pname;
```

Unlike packages like MySQL, we only ship one version of Redis / Valkey. Therefor the version suffix doesn't really serve any purpose. if we're already on it, we could get rid of it too.
