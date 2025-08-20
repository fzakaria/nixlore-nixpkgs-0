From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/treefmt: add biome
Date: Wed, 20 Aug 2025 13:15:19 +0000
Message-ID: <435259.rc2288140692@nixpkgs.nixlore.dev>
In-Reply-To: <435259.patch.f668934bfdfa@nixpkgs.nixlore.dev>
References: <435259@nixpkgs.nixlore.dev> <435259.patch.f668934bfdfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435259#discussion_r2288140692
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -42,6 +42,22 @@ let
> [...]
> +            quoteStyle = "single";
> +            semicolons = "asNeeded";
> +          };
> +          settings.json.formatter.enabled = false;
> +        };
> +        settings.formatter.biome.excludes = [
> +          "*.min.js"
> +          "pkgs/*"

Interesting that this apparently doesn't need `pkgs/**`?

Makes me wonder if this is _actually_ matching any part of the path (effectively `**/pkgs/*/**`, with the leading `**/` and trailing `/**` added implicitly by treefmt)?

If so, I'd expect `pkgs` to work without any `/*` needed.

cc @jfly @brianmcgee
