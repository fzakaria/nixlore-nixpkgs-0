From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 11:02:42 +0000
Message-ID: <438765.c3279955206@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3279955206
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/441680 should fix this once and for all.

>  tailscale fails to build on hydra on master

...correction: that PR + kernel upgrade of Hydra build machines will fix this specific regression once and for all...

(Once that pull reaches the stable channel, affected users who either patched their kernel or are still running a kernel without the regression will build tailscale locally automatically, but anyone running a kernel with the bug still needs to do an "upgrade kernel and reboot into it before they can build tailscale locally" dance or wait until Hydra build systems run the new kernel before they can upgrade)

> as a user of NixOS I would prefer a plan of action for the next time a package gets broken by an update in a singleton package so that this can get fixed semi-automatically.

Setting aside the kernel versus hermetic builds wrinkle, a bugfix in one package regressing another will keep happening, and will require case-by-case decisions on which bug is worse and/or effort to fix forward / work around the bug in one package or the other.

For this specific bug, I'd argue disabling the test made sense (and may still make sense to make upgrading to the fixed kernel smoother) but the hard part there is the judgment call (and gathering information needed for that call), not the implementation. I don't think it's really a problem you can meaningfully automate your way out of.
