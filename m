From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Fri, 24 Jul 2026 08:45:32 +0000
Message-ID: <542871.c5067943355@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5067943355
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean to sound threatening, sorry for my poor choice of words.



> What problem does this solve?

On Node.js repo, we use R to consume a CSV file and output the benchmark results. Currently, using Nix' R installation results in `these 268 paths will be fetched (955.3 MiB download, 2.2 GiB unpacked)` which is a lot. I've been able to reduce that number significantly with an override that disables all features we don't need, but I couldn't find a way to remove the `gcc` dependency from the `rPackages` we're using.
I might be wrong, but to me it seems obvious that a Nix user requiring `R` does not expect to get `gcc` with it, and instead would expect to get it from stdenv (or not at all if they're using `stdenvNoCC`, hence this PR.

FWIW, with this PR and the override, I was able to lower the figures to `these 90 paths will be fetched (237.6 MiB download, 711.4 MiB unpacked)`, so there could be a separate discussion on whether it would make sense for nixpkgs to ship a `Rminimal` variant.
