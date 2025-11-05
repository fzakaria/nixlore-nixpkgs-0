From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 05 Nov 2025 17:04:03 +0000
Message-ID: <454333.c3492358650@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3492358650
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h0nIg Could you please post here a summary of your discussion in Matrix? I am interested to see if there's some context I'm missing that surfaced there.
>
> @adisbladis Are you against just any new features in `meta`? With such stance we'll end up stagnating on some very important aspects of Nixpkgs development, like security in these cases ([#439074 (comment)](https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3476360970) and this PR). As I mentioned in that PR, we did a round of optimisation of this performace-critical code that should allow us to land some features without slowing us down overall.

doesn't look like he is interested in a conversation

https://github.com/user-attachments/assets/27d597fc-30c8-4e0c-a785-36cd37cf9505

@jerith666 @jficz @bivsk @oneingan @stigtsp @CathalMullan @eclairevoyant @tomberek @pbsds @arianvp @06kellyjac @pombredanne @ConnorBaker @nikstur and others:

sorry, no PURL - can someone help please?

I'm tired and frustrated that we still have bogus discussions about 8MB additional memory out of 2600MB of evaluation memory. Even with a feature flag we continue to have this discussion - wtf.

https://github.com/NixOS/nixpkgs/actions/runs/18996522700?pr=454333
(4695549 + 191270 + 2088348 + 2150061) / 1024 / 1024 = 8,7MB diff
(590957759 + 83464891 + 1266555136 + 800003130) / 1024 / 1024 = 2614MB absolute

People would like to address security issues, but they can not because the tracking information is not available in an appropriate way. Without CPE PR and this pURL PR, people need to continue reading various channels / mailing lists / ... to have CVE on their radar, instead of falling back to automated processes.
Requesting CPE is even a formal process, not every software vendor / developer would like to go this way. The universal pURL identifier has benefits which may solve this "formal gap" problem, but different story and the two standards can get combined to achieve a maximum of coverage.....

I reverted the old PR to avoid further fallout, fixed the issue and added a feature flag for further surprises.
@mweinelt do you want to reduce the work for the security team, by enabling others to track vulnerabilities? CVE schema with PURL information has been released: https://github.com/CVEProject/cve-schema/releases/tag/v5.2.0
