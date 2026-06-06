From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 17:50:05 +0000
Message-ID: <487046.rc3367971063@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3367971063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +  pnpmConfigHook,
> +  fetchPnpmDeps,
> +  emptyDirectory,
> +  pnpm_10,
> +}:
> +let
> +  pnpm = pnpm_10;
> +in

I personally don't like this pattern. What is this supposed to suggest? That packages always work with only a single pnpm version? This is not totally correct, and is confusing IMO. I think that some packages might indeed work only with a specific pnpm version, but that should be explained particularly for every package that has that.
