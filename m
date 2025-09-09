From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Tue, 09 Sep 2025 10:56:58 +0000
Message-ID: <438765.c3270146448@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3270146448
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @marienz mentioned https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3239816312 that it's affecting real code (which you may use or not).

I wouldn't recommend downgrading the kernel over this unless you somehow depend on the one related feature I found (services list in the admin console) or notice other breakage. The commits pulled into linux-stable typically fix more real bugs / regressions than they introduce. I'd disable tests or apply the patch (which is pretty painless the way https://github.com/tailscale/tailscale/issues/16966#issuecomment-3246030218 describes, although it'll take a while to build, and you may have to jump through some hoops to build and boot into that kernel without hitting the tailscale build failure on your way there).

The kernel patch is in 6.17-rc5, so once 6.17 releases that should have it (not sure if/when it'll show up in stable release of previous kernels).

> And if you are reliant on Tailscale for connecting to the machine, I think your only choice is temporarily disabling the tests anyway.

Personally I did a little dance of "roll back nixpkgs in flake.lock to a version for which cache.nixos.org still has a pre-built tailscale, apply kernel patch, nixos-rebuild and reboot into patched kernel, roll nixpkgs forward again", which I think would also have worked if I depended on tailscale for that machine.

> Not contributing to solving the kernel issue, but upgrading tailscale to unstable version (1.86.4) solved this issue for me. This might just be because they changed the tests or something else, but at least it's a workaround for now.

tailscale-1.86.4 from unstable fails to build (with `nix build --rebuild`) on an unpatched 6.16.5 kernel (unsurprising, no changes to that portlist module other than adding plan9 support, which doesn't matter), but cache.nixos.org does have a build for it (don't know how to check which kernel hydra built that with...). So using the package from unstable is a workaround, but upgrading tailscale in stable (or upgrading locally) doesn't look like it'll help.

(The lack of hermeticity is annoying but yeah, I think there's not a lot nix or nixpkgs could do here short of "build everything (except the toolchain needed to build the kernel) in a vm", which'd have practical difficulties...)
