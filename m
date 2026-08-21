From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Fri, 21 Aug 2026 13:10:07 +0000
Message-ID: <552662.c5370200230@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5370200230
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin `buildPackages` apparently only contains `stdenvNoCC` and therefore lacks `writeText`. I don't want to dig deeper into a platform I don't run; using `builtins.toFile` instead avoids the eval problems.

Squashed another bug; `nix-build -A tests.fetchurl` now passes (on `x86_64-linux`) (can't post a `nixpkgs-review` report because of an issue with [nixpkgs-review](https://github.com/Mic92/nixpkgs-review/pull/384) - stdenv tries to source the fetched binary file and breaks).
