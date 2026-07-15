From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/tmux: fix newSession option
Date: Wed, 15 Jul 2026 20:24:33 +0000
Message-ID: <542324.c4984953189@nixpkgs.nixlore.dev>
In-Reply-To: <542324@nixpkgs.nixlore.dev>
References: <542324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542324#issuecomment-4984953189
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My core issue is that as it stands newSession doesn't do what the current description says. It never appends to any session, it just keeps iterating upwards.

The [description of the option](https://search.nixos.org/options?channel=26.05&query=newsession&type=options#show=option%253Aprograms.tmux.newSession) says "Automatically spawn a session if trying to attach and none are running.".
So this is about `tmux attach`, if you don't `attach`, the man page says "When tmux is started, it creates a new session with a single window and displays it on screen.", so I suppose this is to be expected.

> My optimal outcome is entering 'tmux' attaches to any current local tmux session, starting a new one if there aren't any available.

I think this is what the option already enables: without it, a `tmux attach` would fail without a session, with it, the session is created if it does not exist.

> Can you confirm that ~/.config/tmux/tmux.conf only contains one line starting with 'new-session', and that line terminates after "new-session -A", prior to opening a new terminal window and running 'tmux' ?

This is about the NixOS module, the module creates `/etc/tmux.conf`, there is a home-manager option that manages the user-specific configs. #468337 was done in a similar way to the PR in home-manager https://github.com/nix-community/home-manager/pull/8307/changes  
`~/.config/tmux/tmux.conf` does not exist on my system.

Would using `tmux attach` to attach to a session (that may be implicitly created) work for you?
