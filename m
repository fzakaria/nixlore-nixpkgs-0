From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Sat, 28 Feb 2026 13:52:01 +0000
Message-ID: <494593.c3977195910@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-3977195910
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally kept the extra sandbox paths.
- Not adding them is extra complexity.
- Even if the interpreters are not accessed through those paths, the impurity is introduced, just through the kernel. Adding the paths is a (maybe weird?) way of documenting that fact.

I wonder, what's the downside to having those paths? Performance impact on sandbox setup?

In either case, I don't feel strongly about this. Feel free.

> Honestly I think non-static emulators should be thrown away altogether but I just want to make the static case happier for now.

- Static emulators are a bit larger, closure-size wise. (Then again, binfmt emulation is a heavy technique anyway.)
- Is e.g. pkgsStatic.wine a thing that builds reliably?
- Building nix packages isn't the only reason you might want binfmt emulation.
