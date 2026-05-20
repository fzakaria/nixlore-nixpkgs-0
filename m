From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Wed, 20 May 2026 00:01:54 +0000
Message-ID: <521148.c4493230294@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4493230294
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I doubt that `fastfetch.minimal` can be built by Hydra.

True, but the `fastfetch` builds are actually very fast, so in practice this shouldn't really matter. Another advantage would be that r-ryantm should stop creating PRs for both `fastfetch` and `fastfetchMinimal` (but maybe there's also another way to tell it to not do that?).

If we really wanted Hydra to keep building both `fastfetch` and `fastfetch.minimal`, we could of course remove the `warnAlias` again and add `fastfetchMinimal = fastfetch.minimal;` to `all-packages.nix`.
