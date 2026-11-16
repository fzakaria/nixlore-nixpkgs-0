From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake: 1.19 -> 1.20
Date: Mon, 16 Nov 2026 19:54:02 +0000
Message-ID: <584572.c6927440736@nixpkgs.nixlore.dev>
In-Reply-To: <584572@nixpkgs.nixlore.dev>
References: <584572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584572#issuecomment-6927440736
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read the commits; nothing here stands out as likely to break.

Here's my summary of what changed...
- Automake itself moved to GPLv3+.

- The helper scripts that get copied into other projects (compile, depcomp, missing, test-driver and so on) now say GPLv3, **but** they keep their special exception. So nothing changes for packages that ship them. Good.

- The install now uses share/aclocal-1.20 and share/automake-1.20, and the binaries are automake-1.20 and aclocal-1.20. Fine. Nothing in nixpkgs depends on that, at least that I could find with a grep.

Changes that I bet will reach packages using `autoreconfHook`...

- The background sleep is back. Since 2022 a condition in `m4/sanity.m4` was always true, so a background sleep never ran. configure now starts a short sleep (claims to be usually 0.01s, at most 2s) and waits for it before config.status. It runs while the rest of configure is working, so it _shouldn't_ slow builds.

- New jobserver prefix. Every generated compile and link rule now starts with `$(AM_JOBSERVER)`. It's empty unless a package is configured with `--enable-jobserver`. This does nothing by default.
  - We could follow up by setting `--enable-jobserver` which would let `-flto=jobserver` builds share make's job limit.

- More characters are rejected in srcdir. Configure now refuses `:` `;` `|` `<` `>` `(` `)` in srcdir. The only way to hit this is a source tarball whose top-level folder name has one, I think.

- Packages built with `-Wall` `-Werror` would fail on any new warning. But in point of fact I think there are fewer now. The spurious "redefinition" warnings for targets declared in overlapping conditionals are gone. The only new one fires when a package mixes `:` and `::` rules for the same target in overlapping conditionals, and make would reject that anyway.

Smaller stuff I noticed.

- lex and yacc rules now create their output directory first.
- Link dependencies through LDADD and LIBADD are tracked whatever order the targets come in.
