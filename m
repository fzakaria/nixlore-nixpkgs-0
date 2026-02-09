From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytdl-sub-2025.11.18: Tries to run integration tests (unsafe, and non deterministic)
Date: Mon, 09 Feb 2026 12:06:46 +0000
Message-ID: <487210.c3871331440@nixpkgs.nixlore.dev>
In-Reply-To: <487210@nixpkgs.nixlore.dev>
References: <487210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487210#issuecomment-3871331440
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is a problem? A quick glance at the source code (though I am by no means familiar at all) shows a lot of mock constructs, and the nix sandbox disallows network connections as well doesn't it? The fact that these run at all and succeed would thus indicate that no actual internet requests are happening, and everything is just run using mock 'downloads' through pytest fixtures.
> 
> I've run a local build myself, with sandbox enabled, and noted that there are a bunch of errors for the integration tests, but they still pass, so I'm not entirely sure. Happy to be proven wrong.

I think last time I installed it, it just downloaded the prebuilt binaries. I don't know why this time it tried to build the package locally. I have noticed a similar behaviour in respect with Python: sometimes my system (`/etc/nixos/configuration.nix`) downloads prebuilt binaries, sometimes it tries to build Python locally.

For ytdl, it got stuck on running the tests for a few minutes so I cancelled the upgrade.

I didn't look at the tests, but I just guessed it is trying to download files from real targets due to tests taking some time to run.
