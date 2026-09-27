From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 27 Sep 2026 22:53:59 +0000
Message-ID: <565635.r5332513018@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#pullrequestreview-5332513018
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i took some time to sit down and play with the binaries this produces, and what i've concluded is:

as best as i can tell, this does not bring the go derivation to a completely correct state, but it seems to me to be a marked *improvement*, and as far as i can tell, it does not necessarily *regress* any use cases. i think it will take further work (that you've started!) to get it completely correct, but this is a solid first step to uncursing the *definitely* incorrect current state.

the use case i think this brings closer to correctness: cross-compiling binaries using go for another platform. as best i can tell, these binaries (e.g. `pkgsCross.aarch64-multiplatform.caddy`) work completely fine on the platforms they're meant to run on. i *have* noticed that if one builds `pkgsCross.aarch64-multiplatform.goverview` before and after this pr, there are some differences in the output (viewed with `diffoscope`). i'm honesty not certain why this is, but the binaries appear to work fine nonetheless.

this review is sort of "thinking out loud", but i hope it helps convey where my understanding of this is at. consider this a sort of +½. i don't feel confident enough in all of the mechanisms/toolchains here to give this a strong approval, but from what i do know, this seems fine.
