From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 20 Jul 2026 16:34:21 +0000
Message-ID: <509697.c5024645967@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-5024645967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix print-dev-env` has been integrated in projects like direnv, so I'm not sure removing it is the right call just for that reason, but also having a bash-specific file sounds pretty useful just from a perspective of enabling users to load it into any bash session. That's useful independent of a `nix print-dev-env` command.

What I did a PoC of this, I had three standard files in mind for three use cases of varying fidelity to how things would look in a build:
- a shell launcher script that runs the correct bash, etc
- a bash-specific script for loading into bash/zsh sessions that aren't controlled by the launcher
- a portable "env" file that only has the environment variables, for other shells (fish, etc)

I'm pretty sure all three use cases have sufficient user base to warrant supporting them in the new interface.
