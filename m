From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Wed, 04 Feb 2026 23:00:07 +0000
Message-ID: <483139.c3850162219@nixpkgs.nixlore.dev>
In-Reply-To: <483139@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#issuecomment-3850162219
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if using a systemd service to launch quickshell, a manual service reload will be needed in case of a package or config update. Using `restartTriggers` should make this a non-issue, but it doesn't seem to work as it should.

I am using `noctalia-shell` as a systemd user service and it restarts that systemd service whenever the `noctalia-shell` actually changes.

The `noctalia-shell` uses `quickshell` here: https://github.com/noctalia-dev/noctalia-shell/blob/b40d8724543299c934a51dac92c3590178aa92de/nix/package.nix#L88.

The user service is defined here: https://github.com/noctalia-dev/noctalia-shell/blob/b40d8724543299c934a51dac92c3590178aa92de/nix/home-module.nix#L185-L209.

This systemd service is setting a bunch of `X-Restart-Triggers` and it works really well on my machine.

I am using the home-manager module for the shell and activate it here in my own config: https://github.com/liquidnya/infrastructure/blob/1b2556eb298c07ca235a6a0a7294c66e9030c5ab/modules/noctalia/home.nix#L20C1-L20C35.
