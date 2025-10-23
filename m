From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: observe `<result>.__overriders`
Date: Thu, 23 Oct 2025 21:01:07 +0000
Message-ID: <454997.r3372676069@nixpkgs.nixlore.dev>
In-Reply-To: <454997@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997#pullrequestreview-3372676069
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this!

FWIW, I think this shouldn’t block https://github.com/NixOS/nixpkgs/pull/445668 because `llvmPackages.overrideScope` didn’t previously exist – so its result not having `.override` is not a critical issue, just an unfortunate one. My review comments there were only about the need to ensure the Darwin `stdenv`’s use of it don’t clobber it, and to ensure that we can provide an `.override` that actually works there, but it seems that can be achieved by hand for now.

However, solving this problem in general is of course important. I hope you don’t mind me wanting to take some time to think about this approach, as this area of things is relevant to the `by-name` work I’m doing with @wolfgangwalther, and I worry a little about adding this to 25.11 and then potentially wanting to break it shortly after.

(To be clear, though, I don’t want to punt on this indefinitely, and although https://github.com/NixOS/nixpkgs/issues/273815 has been relevant to my thinking, I would not want to couple the kinds of solutions I’m thinking about to a meaningful breaking change in the `stdenv.mkDerivation` interface – I am hoping we can achieve something relatively general that preserves good backwards compatibility with our existing APIs, but I don’t object to smaller changes that work well.)
