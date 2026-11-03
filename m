From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Tue, 03 Nov 2026 13:32:27 +0000
Message-ID: <578540.c6605170343@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6605170343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks a  lot for digging into it. Multiple runs of hyperfine (n=10, `nix-build  -A nixosTests.nixos-test-driver.nspawn-interactive --check`) I have zero test failures on the machine I where I initially reported that every second to third run fails. I think I'm sufficiently confident in this being the culprit then.

Personally, I'd propose to try the `-noreset` thing (happy to test as the person who seems to have provoked this failure the most) and land this. Patching X.org feels like we're deep in unknown unknown territory (given that I always hear about X11 in general being hardly maintained these days I'm assuming that you're not deep into its internals too, please say so if I'm wrong about this).

The patch you have here might ideally be sent upstream such that we can revert the `-noreset` patch once it's in a release we distribute. At the end of the day that's a call for the xorg maintainer (cc @nick-linux8).
