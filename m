From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 19:00:11 +0000
Message-ID: <487046.rc3368056289@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3367971063@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3367971063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3368056289
X-GitHub-Login: Scrumplex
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

The primary issue here is breaking changes in pnpm's store format. For example pnpm 10 replaced the old json based index with an sqlite database, meaning that fetchPnpmDeps output will be different when swapping from pnpm_9 to pnpm_10.

We can only do so much during our fixup phase sadly
