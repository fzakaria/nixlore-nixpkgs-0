From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytdl-sub-2025.11.18: Tries to run integration tests (unsafe, and non deterministic)
Date: Mon, 09 Feb 2026 12:55:09 +0000
Message-ID: <487210.c3871546184@nixpkgs.nixlore.dev>
In-Reply-To: <487210@nixpkgs.nixlore.dev>
References: <487210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487210#issuecomment-3871546184
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure this is a problem? A quick glance at the source code (though I am by no means familiar at all) shows a lot of mock constructs, and the nix sandbox disallows network connections as well doesn't it? The fact that these run at all and succeed would thus indicate that no actual internet requests are happening, and everything is just run using mock 'downloads' through pytest fixtures.
> > I've run a local build myself, with sandbox enabled, and noted that there are a bunch of errors for the integration tests, but they still pass, so I'm not entirely sure. Happy to be proven wrong.
> 
> I think last time I installed it, it just downloaded the prebuilt binaries. I don't know why this time it tried to build the package locally. I have noticed a similar behaviour in respect with Python: sometimes my system (`/etc/nixos/configuration.nix`) downloads prebuilt binaries, sometimes it tries to build Python locally.
> 
> For ytdl, it got stuck on running the tests for a few minutes so I cancelled the upgrade.
> 
> I didn't look at the tests, but I just guessed it is trying to download files from real targets due to tests taking some time to run.

To me, that sounds like the package in general was just broken for a bit. When our ci system (hydra.nixos.org) fails to build the packages, the specification for how to build it is still available in nixpkgs, so your local system tries to build them. This is likely the behaviour you see, and often leads to it failing in the same way as the ci system, as you're following the same instructions. It's likely that it timed out both in the hydra ci and your local machine either because of some problem with the build instructions of dependencies.

Oh, I just noticed the maintainers weren't pinged @LoCrealloc @Defelo. They're the ones who maintain the package 'derivation', and might know more about the situation.
