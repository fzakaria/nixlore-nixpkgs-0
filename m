From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Fri, 28 Aug 2026 08:24:39 +0000
Message-ID: <462034.c5450218954@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-5450218954
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyways, the amount of ridiculous comments now for basic optimizations is embarassing.

I got time to take a good look at how the agent optimise `fetchFromGitProviderSimple`, and it is surprisingly trivial.
In short,
1. Pass fewer arguments to the result derivation.
2. Handle plain set / fixed-point arguments by hand in `fetchFromGitProviderSimple`.

I'll adjust my initial implementation and integrate these concept.
The code should be much cleaner then.

@llakala I apologise for requesting your review before even reviewing the diff myself.

I only meant to ask if the overhead (+0.6% heap size and +0.7% total bytes) was acceptable.
