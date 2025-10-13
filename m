From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rgp: RadeonGPUProfiler broken
Date: Mon, 13 Oct 2025 15:33:52 +0000
Message-ID: <449593.c3398014986@nixpkgs.nixlore.dev>
In-Reply-To: <449593@nixpkgs.nixlore.dev>
References: <449593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449593#issuecomment-3398014986
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully they support wayland soon since capturing is a bit roundabout now

It’s not much mesa can do to support this, it’s that wayland does not have a commonly supported way to add shortcuts, so there’s no way for the mesa capturing to see if you press F1 or not.

The current way to go for wayland is `MESA_VK_TRACE_TRIGGER=/tmp/trigger` and registering a keyboard shortcut in your compositor that maps e.g. F1 to `touch /tmp/trigger`.

> am I supposed to be running
> `/nix/store/6z9qgsh65bggdbir9fm2clc591098jsw-rgp-2.5/opt/rgp/scripts/setup.sh`?

For rmv apparently yes. Everything else should work fine without running that script (the script is not long, you can inspect it by hand).
