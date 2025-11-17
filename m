From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-vmr: correct the broken platform entry
Date: Mon, 17 Nov 2025 12:54:15 +0000
Message-ID: <462215.c3541695665@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215#issuecomment-3541695665
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand this correctly, Rosetta is used on a aarch64-darwin system to run the x86_64-darwin version of Nix, and that is what causing the issues when building dotnet for x86_64-darwin?

Yeah.  Hydra has machines that are marked as capable of running x86_64-darwin, but it doesn't differentiate native ones.

> Shall I open an issue that mentions this PR? Since it's more of a discussion at this point.

There actually is an issue: #294088

> After further investigation, I believe there's a legit issue that leads to an indefinite hang on x86_64-darwin. I haven't been able to test on a native x86_64-darwin machine. If anyone has access to one, and is willing to build this package, it would be appreciated.

So you might be the first candidate for testing this.  If you have time to try a build it would be nice to know if it works.  I would start with dotnet 8, since it's least likely to have been fixed upstream.
