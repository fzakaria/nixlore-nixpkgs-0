From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig writes store path, shown at boot password prompt
Date: Mon, 08 Jun 2026 22:11:50 +0000
Message-ID: <529189.c4653995970@nixpkgs.nixlore.dev>
In-Reply-To: <529189@nixpkgs.nixlore.dev>
References: <529189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529189#issuecomment-4653995970
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KEYMAP= is meant to be a short keymap name (defaults to us), not a path — see

Not necessarily, KEYMAP is just the main argument of `loadkeys`, so it can be filename relative to /share/keymaps/ or a full path.

I would say that systemd wrongly assumed it would be just a filename.

You could try adding the result of `xkbcomp` to `consoleEnv` and using a filename in `console.keyMap`, but it's not that the current code is wrong.
