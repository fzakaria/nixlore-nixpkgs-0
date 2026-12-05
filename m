From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 16:45:00 +0000
Message-ID: <591060.c7441562609@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7441562609
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks very intriguing: a Haskell bootstrap path. I'm all for bootstrapping. In terms of using this as **the** bootstrap seed for nixpkgs Haskell packages, a few questions would be worth thinking about:

1. As others have brought up: what's the length of the final bootstrap chain, in terms of build time?
2. Also as others have brought up, what are the prospects for bootstrapping on aarch64?
3. Are there guarantees that upstream will see continued maintenance, seeing as it is less than 3 months old?
4. Similarly, how do we ensure we get the “bootstrap value” from this? To me this would come from knowing that we import code in the preferred form, as e.g. GPL puts it: we can audit the code for backdoors, study and understand it and further develop it as need. I think we have a step in the right direction, but it seems upstream code is chiefly machine-generated – to me, in a way that is akin to autoconf output.

To further expand upon (4), I recall that xz-utils was compromised in part via a spoofed autoconf script. To be clear, I'm not accusing upstream of foul play here. I believe they are ordinary folks who are just as excited about bootstrapping as I am. That being said, I think introducing a new upstream source of machine-generated code actually brings the project farther from the trustworthiness benefits of bootstrapping, compared to trusting official binaries.

This comes down to taste of course, so I'm not strongly opposing this bootstrap path. I see it as worth a wider discussion, still.
