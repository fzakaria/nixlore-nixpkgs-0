From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/javascript: clarify `pnpm.override` x cross-compilation
Date: Sat, 03 Jan 2026 21:33:28 +0000
Message-ID: <472622.rc2659162466@nixpkgs.nixlore.dev>
In-Reply-To: <472622.patch.b220855171d1@nixpkgs.nixlore.dev>
References: <472622@nixpkgs.nixlore.dev> <472622.patch.b220855171d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472622#discussion_r2659162466
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -376,9 +374,9 @@ It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnp
>     stdenv,
>   }:
>  +let
> -+  # Optionally override pnpm to use a custom nodejs version
> ++  # If necessary, override pnpm to use a custom nodejs version
>  +  # Make sure that the same nodejs version is referenced in nativeBuildInputs
> -+  # pnpm = pnpm_10.override { nodejs = nodejs_20; };
> ++  # pnpm = buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_20; };

As far as I can tell, we can override pnpm_10, without using the `buildPackages` scope here.
