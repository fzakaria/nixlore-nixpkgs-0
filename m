From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Sun, 26 Jul 2026 15:19:24 +0000
Message-ID: <542722.c5084100623@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5084100623
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My initial design involved the Nix packager (you) making a Python dict literal in the source code, but I was informed that the Nix build recipe would need to use Bash and awk or sed to cconstruct that, so I added a small parser to help with that.

I'm not sure where this info is coming from, but we have substituteInPlace, which can be used to replace placeholders, and is frequently used. Plus a bunch of requirements of having a shell available in stdenv. So it's not too much of a big deal, and I'd rather patch a reference in source code that I can inspect after a fact, than writing a text file in an ad-hoc-defined format, that also needs to be present in the output, plus all the parser code. If you'd still be up to change this, I'd be happy to adapt to this in this PR. And generally I'd happy to give some input on packaging-related topics, feel free to reach out (IRC is fine).

Regarding nextpnr-ecp5 and nextpnr-ice40 in your next comment. nixpkgs really tries to use the latest release of all packages, and having custom overrides to bring in other variants has historically bitrotten quickly. Other distros also have similar policies. Is this just a "we need more recent code that's not yet in a tagged release", and is it possible to nudge upstream(s) to do a release? That would probably be less headaches for everyone.
