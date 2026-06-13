From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: don't strip upstream binaries on darwin
Date: Sat, 13 Jun 2026 12:25:42 +0000
Message-ID: <528893.c4698513260@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893#issuecomment-4698513260
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Artturin @FlameFlag @Infinidoge @jopejoe1 @Scrumplex (for some reason the discord maintainers aren't found by the bot if the package being updated is a darwin variant)

Though this works, weird:
```ShellSession
$ nix eval --impure --expr 'with import ./. {system="aarch64-darwin";}; discord.meta.maintainers |> map (m: m.github)'
[ "Artturin" "FlameFlag" "Infinidoge" "jopejoe1" "Scrumplex" ]
```
