From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Thu, 08 Jan 2026 11:39:56 +0000
Message-ID: <474174.c3723484181@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3723484181
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because it was removed... not actually required. just use Hyprland.desktop file now

It wasn't. Can you try this in a repl?

```nix
:b (builtins.elemAt 0 config.services.displayManager.sessionPackages)
```
replacing `0` with whatever position hyprland is in. After it builds (should just give you the outPath directly), check `$out/share/wayland-sessions` for both `hyprland.desktop` and `hyprland-uwsm.desktop`. If the latter doesn't show up, I might've incorrectly set the `NO_UWSM` flag.
