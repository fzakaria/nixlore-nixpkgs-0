From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Thu, 05 Feb 2026 13:10:41 +0000
Message-ID: <486900.c3853559042@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3853559042
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason you get the warning is running the app with `nix run` or `nix-build ... && ./result/bin/opentrack`, when its added to `environment.systemPackages`, Qt will be able to find the desktop entry file in `$XDG_DATA_DIRS`.

re
> Might be worth reporting upstream.

I think this only happens on NixOS because of the `.opentrack-wrapped` wrapper stuff, Qt uses `/proc/self/exe` when not explicitly setting an appid, which is the wrapped binary name instead of `opentrack`.
I installed opentrack on Fedora Gnome and the upstream code sets `xdg_toplevel#39.set_app_id("opentrack")` just fine without patches there.
