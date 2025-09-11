From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 16:33:43 +0000
Message-ID: <438765.c3281777673@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3281777673
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests raised the alarm. After many users were already on an issue kernel, but raised nonetheless.

We could write NixOS tests using new kernel updates to rebuild a subset of important software on that kernel. However our build infra is already stressed, I don't think we have the spare capacity to also be regression testing kernel releases.

We have some tailscale VM testing via headscale but the breadth of features tested isn't particularly broad so probably didn't touch on these particular "portlist" related features. Additionally I don't know if that headscale nixos test is a channel blocker.

We could disable potentially error prone tests but near anything can be error prone when faced with kernel regression.
We could fully disable all tests just in case, to ensure tailscale at-least always builds, but having some awareness of issues is important.

We can disable the problem tests for now on 25.05 to get rebuilds working, but rebuilds will also automatically start working again when the cache is populated.
For now an `overrideAttrs` will suffice.

Additional thoughts on approach or how to improve process are welcome.

---

I think a pinned GH issue would have been nice, with a simple summary of actions you can take and why. But IDK who has access to do that. 
Also the regression fix taking longer than expected to land probably added to things.
