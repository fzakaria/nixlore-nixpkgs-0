From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sun, 01 Feb 2026 05:59:24 +0000
Message-ID: <485596.c3830434223@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#issuecomment-3830434223
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like most of this could have prevented if #485707 had happened earlier or if this PR here was marked as draft or communicated as such.

Instead, what I saw were two committers who just implemented and merged #483216, on their way to sprint through this PR here, without pinging anyone, not even `meta.maintainers`.

I am sorry if I read the room on this wrong, but I genuinely feared that this may be merged in less than 24h.
For reference, #483216 was opened a week ago, the first review happened at 2026-01-31 and only 10 hours later it was merged. I get that treewides rot extremely fast and are special, but still. 10 hours between the first review and merge. That was my point of reference for you two.

I really don't get what would have been so hard to ask virtually anyone involved prior to investing hours of time into this.

Be it hexa to ask whether he is even interested in something like this.
Or the `pkgs.forgejo-runner.meta.maintainers` to ask if they are okay with the init of `nixos/forgejo-runner` that would share its base together with `nixos/gitea-actions-runner`.

The sole purpose of your PR was to initialize and alias `nixos/forgejo-runner` to `nixos/gitea-actions-runner` and for that you had to refactor large parts of it. The refactor alone isn't the issue and that's not where you are overstepping boundaries, assuming that you would have review requested hexa eventually. The issue is that you are initializing `nixos/forgejo-runner` and deciding every little detail about it without pinging `pkgs.forgejo-runner.meta.maintainers` on the base of a refactor that may become completely redundant if `nixos/forgejo-runner` and `nixos/gitea-actions-runner` opt to move independently of another, similar to `nixos/gitea` and `nixos/forgejo`.

Please don't just add a module for a package without pinging the corresponding package maintainers.
