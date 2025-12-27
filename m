From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Sat, 27 Dec 2025 00:30:53 +0000
Message-ID: <437368.c3693517408@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3693517408
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, in my case the problem is mundane. Now that upstream is `scudo_standalone`, the correct environment variable value changed from `ZeroContents=1` to `zero_contents=true` [etc](https://llvm.org/docs/ScudoHardenedAllocator.html#options). I'm not using the hardened profile (which Emily patched) but my own config which hardcodes this, and it isn't in the breaking-changes list.
