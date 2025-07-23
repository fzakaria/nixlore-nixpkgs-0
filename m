From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 15:13:10 +0000
Message-ID: <426828.c3109062821@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109062821
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having functions (that aren't package expressions) at the top-level would be confusing. IMO it merits going in some other namespace (there's a `pkgs.lib` right?)

There is. `pkgs.lib` is an alias for `lib`. I think it's there solely as a parameter to `callPackage`. There's also `pkgs.pkgs`, which is an alias for `pkgs`, presumably for the same reason.

Honestly, everything except the generator could just go in `lib`, though. nezia suggested we put something in `pkgs.writers`, maybe it makes sense to split the KDL type into somewhere under `lib`, and the generator to `pkgs.writers`? This could allow neat separation of parameters, because only the generator needs the version. We could make it a parameter only to the `pkgs.writers`, and have the `lib` be version-free? KDL is sufficiently "simple" that i don't think we *should* be needing any configuration for the `lib` part of it; maybe it doesn't need to be a function at all.

So, `lib.kdl`?
