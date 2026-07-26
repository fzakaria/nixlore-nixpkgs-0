From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Sun, 26 Jul 2026 21:21:42 +0000
Message-ID: <545966.c5085455027@nixpkgs.nixlore.dev>
In-Reply-To: <545966@nixpkgs.nixlore.dev>
References: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966#issuecomment-5085455027
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The empty copy that bricked my boot was substituted from cache.nixos-cuda.org (signed by it, ultimate:false) — that cache built on the empty side too, so it reaches its users.

I've checked `nix derivation show --store https://cache.nixos-cuda.org /nix/store/k9bcmgjwcbkcxv34jdw8df2q1dkal2dg-nvidia-x11-595.71.05.drv` and it resolves to the same output I've mentioned before.

Fetching the file in question with `nix store cat --store https://cache.nixos-cuda.org -/nix/store/wlfmcl2p1ky39plx7xba4azgn0y74mi0-nvidia-x11-595.71.05-bin/share/dbus-1/system.d/nvidia-dbus.conf` also shows the expected content.

So it appears the hosted file is correct as well.

> Net: builder.sh installing on [ -e ] rather than [ -s ] turns a non-deterministic empty extract into a silently unbootable system. I'd like to send the [ -s ] guard (error on an empty extract) as a robustness fix independent of the underlying race — OK to open that PR?

The proposed solution would not work since that check is there explicitly because some older versions of the driver don't have a dbus configuration. Which would then trigger the error.

Additionally its a solution without a clear problem, since the scenario you're describing should not happen on a normal build and could happen with any of the other configuration files.

To be honest, this sounds like an issue that should be solved in nixos with validation on the d-bus configurations. (Like udev rules get validated during the nixos build)
