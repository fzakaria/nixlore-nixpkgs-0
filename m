From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: move ed from nativeCheckInputs to nativeBuildInputs
Date: Thu, 19 Nov 2026 19:55:05 +0000
Message-ID: <590031.c7020527847@nixpkgs.nixlore.dev>
In-Reply-To: <590031@nixpkgs.nixlore.dev>
References: <590031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590031#issuecomment-7020527847
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews — both points were correct.

Cross builds: ed is now a buildInputs (target platform) input in 7aee9892b, so
the baked path points at the target's ed, not the build machine's. My earlier
claim that the native output was byte-identical was wrong: a fresh eval shows
a different output path, and CI computed 79,561 rebuilds, so the base branch
is now staging. I could not finish a local rebuild here because toolchain
substitution timed out; CI will do the build.

Template: restored, with the previously removed entries back in place.
Prose: the PR description, the commit message and this comment have been
rewritten with minimal assistance, disclosed in the trailer.

If your local change covers the same ground, happy for mine to be superseded.
