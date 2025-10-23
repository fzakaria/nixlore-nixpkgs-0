From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: observe `<result>.__overriders`
Date: Thu, 23 Oct 2025 23:14:08 +0000
Message-ID: <454997.c3439676364@nixpkgs.nixlore.dev>
In-Reply-To: <454997@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997#issuecomment-3439676364
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I think this shouldn’t block https://github.com/NixOS/nixpkgs/pull/445668 because `llvmPackages.overrideScope` didn’t previously exist – so its result not having `.override` is not a critical issue, just an unfortunate one. My review comments there were only about the need to ensure the Darwin `stdenv`’s use of it don’t clobber it, and to ensure that we can provide an `.override` that actually works there, but it seems that can be achieved by hand for now.

Thank you for explaining and clarifying it! The discussion thread is quite long under that PR, and I only have a vague impression about it.

> However, solving this problem in general is of course important. I hope you don’t mind me wanting to take some time to think about this approach, as this area of things is relevant to the `by-name` work I’m doing with @wolfgangwalther, and I worry a little about adding this to 25.11 and then potentially wanting to break it shortly after.

This change affects the whole `pkgs`, and changes like this inherently require more consensus and review effort. It's sensible to defer its merge after the 25.11 release.
