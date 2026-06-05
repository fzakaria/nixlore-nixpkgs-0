From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 03:47:04 +0000
Message-ID: <528135.c4627910393@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4627910393
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building the wrapper in Hydra and fetching locally is actually more expensive than just [building] the wrapper locally

This is often true, and it's why we have the [`preferLocalBuild`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-preferLocalBuild) and [`allowSubstitutes`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-allowSubstitutes) derivation attributes (these are what `runCommandLocal` uses).

Setting `hydraPlatforms = []` is still useful, to avoid hydra doing wasted work, or being blocked by flaky builds. But if the goal is to have packages built locally, then the above options should be used too (first).

EDIT: worth noting that anything cheap enough to justify `allowSubstitutes = false`, is _probably_ also cheap enough that hydra will hardly notice the additional workload of building it. I assume.

EDIT2: `symlinkJoin` also configures these attributes by default:
https://github.com/NixOS/nixpkgs/blob/b10396a109aa18102ffc2dc611fdab658656af79/pkgs/build-support/trivial-builders/default.nix#L546-L547

---

I agree that nix-index shouldn't be restricted to hydra-built packages. It should ideally see the same thing as NixOS Search.

I assume the reason it's been restricted to hydra-built packages is that it actually downloads builds and scans their `$out/bin`? For non-cached packages, it'd have to rely on `meta.mainProgram` alone, meaning it wouldn't index secondary executables.
