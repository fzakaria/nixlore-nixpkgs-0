From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf: don't source automatically
Date: Sun, 24 Aug 2025 06:14:23 +0000
Message-ID: <433661.c3217859287@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661#issuecomment-3217859287
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It's not removing part of the package. This change isn't removing a feature but rather correcting `fzf`'s Fish shell integration. The [official document](https://github.com/junegunn/fzf#setting-up-shell-integration) recommends activating it with `fzf --fish | source`, where `fzf --fish` outputs the exact content of `shell/key_bindings.fish` and activates it. The previous method of copying `shell/key_bindings.fish` into vendor directories caused it to be sourced and activated automatically, which differs from the behavior for `bash`/`zsh` and other package manager installations. This code was likely necessary for older versions of fzf, as the command was only added about a year ago.
