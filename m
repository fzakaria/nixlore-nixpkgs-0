From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sat, 15 Aug 2026 12:40:32 +0000
Message-ID: <552662.c5302266262@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5302266262
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's somewhat unsatisfactory to flatten the structured arrays, but since the builder is hacky anyway (as declared by its own comment), and this at least doesn't complicate things too much, it's perhaps acceptable?

Alternatively, we could allow them to be arrays, but then we need to also change how `./builder.sh` treats it, while still respecting that `NIX_MIRRORS_$site` (if set) will still be a space-separated string.

I think I prefer the current (flattened) implementation because we can just check that the mirrors file is identical and things downstream of that should not notice the change at all.
