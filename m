From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: drop x86_64-darwin from supported systems
Date: Mon, 29 Jun 2026 15:01:22 +0000
Message-ID: <536674.c4833976206@nixpkgs.nixlore.dev>
In-Reply-To: <536674@nixpkgs.nixlore.dev>
References: <536674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536674#issuecomment-4833976206
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries :) For reference, the drop sequence was https://github.com/NixOS/nixpkgs/pull/493997 → https://github.com/NixOS/nixpkgs/pull/492160 → https://github.com/NixOS/nixpkgs/pull/493096 → https://github.com/NixOS/nixpkgs/pull/492189 → https://github.com/NixOS/nixpkgs/pull/535508, with more clean‐ups and minor fixes pending. The first four had to be split up as each one unblocked CI for the next. There’s still the issue of https://github.com/NixOS/nixpkgs/pull/535855 failing CI, but we can probably just bypass that, or otherwise cherry‐pick https://github.com/NixOS/nixpkgs/pull/493096 right before landing it.

The reason it’d break things to do this on `master` now is that Hydra uses the default `supportedSystems` that reads from this file, so the next `nixpkgs-unstable` bump would stop building for `x86_64-darwin`. That would result in uncached packages (and potential breakage from CI not catching eval issues) without the accompanying error message from https://github.com/NixOS/nixpkgs/pull/492189, which would be bad UX for users. Landing it all with a `staging-next` cycle that rebuilds the world means that we sync up all of CI no longer checking the platform + an error message for users + everything being uncached. (We could temporarily override `supportedSystems` in Hydra, as we did for the `stdenv`‐only `staging` jobset while waiting for the drop to land, but there doesn’t seem to be any point in this case.)

(We need an error before we stop caching packages, and can no longer easily cache packages with an error, but it’s not strictly required to line that up with a `staging-next` cycle; we could have done it on `master` as well. However, it felt natural to me to line the two up: one, because `staging-next` rebuilding the world is obviously a good time to start saving the work of building for the platform, whereas incremental channel updates between cycles are less expensive; and two, because if a user happened to try overriding the error and saw that most things still seemed to be cached and working, they might be in for a rude surprise once the next `staging-next` lands and they begin bootstrapping everything from scratch – which would then fail, because of the clean‐ups in https://github.com/NixOS/nixpkgs/pull/535508.

The latter is admittedly not a huge UX concern because we deliberately don’t advertise the override in the error message, but it felt cleaner overall to me to do it like this.)
