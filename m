From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Fri, 17 Oct 2025 09:44:07 +0000
Message-ID: <452519.c3414681881@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3414681881
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for using an explicit Python while most of the ecosystem in nixpkgs just sticks with python3?

Apart from the points mentioned in my previous comments, the whole `KLUCTL_USE_SYSTEM_PYTHON` was created specifically as a workaround for NixOS after patching the embedded Python version proved difficult. Our kluctl package here still embeds a whole Python distribution that remains unused, so I'd also question how much storage we're actually saving relative to the size of kluctl itself by not pulling in an older Python version.
I wouldn't discount the "the version you see in Nix is tested properly" so easily either. Nix is probably the only platform that uses a non-embedded version of Python, and the original intent in pinning our version was to match the environment everywhere else.
I know there was a case a few versions ago where using Python 3.11 instead of 3.10 caused kluctl to generate some deprecation warnings while running, but it didn't prevent kluctl from working as intended.

But I do get that it should work in theory, if we had any tests here that called Python (e.g. `kluctl render`) and checked if the output was as expected and free of deprecation messages or errors, I'd be more comfortable merging this and we wouldn't need to rely on an unknown number of unstable kluctl users to report issues.
Would you be ready to add that as part of this PR?
