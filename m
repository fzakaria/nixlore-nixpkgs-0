From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sat, 20 Dec 2025 19:30:55 +0000
Message-ID: <472619.c3678056068@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3678056068
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious why it was working before and turns out that before #469437 we were always using `pnpm_10` without overrides because `pnpm.configHook` was always using the toplevel one. Given that, I'm fine with removing overrides since that's how it worked up until now, unless someone has a better idea.

***

> in our case, `pnpm_10` only ever goes into `nativeBuildInputs`, so the `override` isn't problematic if we're explicit about sourcing everything for the right platform: `pnpm = buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_22; }`.

Why do we need to also specify `buildPackages` for `nodejs_22`? I would expect that `buildPackages.pnpm_10.override { nodejs = nodejs_22; }` will be working since `pnpm` is built for the build machine and `nodejs_22` is correctly spliced, however, I've checked that and we still end up with wrongly patched shebangs.
