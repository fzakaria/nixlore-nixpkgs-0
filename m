From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-confinement: Service fails when running an instanced service in parallel
Date: Mon, 24 Nov 2025 16:52:30 +0000
Message-ID: <464323.c3571778373@nixpkgs.nixlore.dev>
In-Reply-To: <464323@nixpkgs.nixlore.dev>
References: <464323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464323#issuecomment-3571778373
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the report and the reproducer!

This actually is a regression that we didn't catch in https://github.com/NixOS/nixpkgs/pull/289593.

The reason this happens is because the unit name is used in `/run/confinement/NAME` and since this is a template unit, all the instances use `/run/confinement/fortune-` in this case, which they shouldn't.

Using `/run/confinement/%n` instead should™ fix the issue, I'll create a PR for that.
