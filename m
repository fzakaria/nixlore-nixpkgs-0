From: "AGuyMarc" <AGuyMarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Mon, 02 Nov 2026 02:58:43 +0000
Message-ID: <555371.c6567970100@nixpkgs.nixlore.dev>
In-Reply-To: <555371@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371#issuecomment-6567970100
X-GitHub-Login: AGuyMarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, and sorry for the long silence.

All points addressed in the two rewritten `init` commits (force-pushed):

- `rec { … }` → `(finalAttrs: { … })`, with `inherit (finalAttrs) …` / `${finalAttrs.version}` where relevant.
- Source now comes from GitHub (`fetchFromGitHub`, tags `v0.2.5` / `v0.2.6`) instead of PyPI.
  This also fixes the build failure reported by nixpkgs-review: the test suite checks the
  version in the man page (`lsdisplay.1` / `lsgpus.1`), which the PyPI sdist does not ship.
  Since the man pages are now in `src`, they are installed too (`installManPage`).
- Custom `checkPhase` replaced by `unittestCheckHook` (`unittestFlagsArray = [ "-s" "tests" "-v" ]`).

I do not have Nix on this machine, so the hashes were computed from the GitHub tarballs
with a NAR-serialising script; if either is off, the eval error will say so and I will
fix it right away.
