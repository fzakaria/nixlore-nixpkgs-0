From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: enrolling into the console doesn't work
Date: Sun, 28 Sep 2025 16:34:22 +0000
Message-ID: <446764.c3343859376@nixpkgs.nixlore.dev>
In-Reply-To: <446764@nixpkgs.nixlore.dev>
References: <446764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446764#issuecomment-3343859376
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for creating the issue!

> Should I make a pull request with those fixes?

No need for that. I'll include it to [my PR].

> In my troubleshooting I also discovered that there's a superfluous ] [here](https://github.com/NixOS/nixpkgs/blob/a5309fcd53ef6764fa075614b6d643a196724d30/nixos/modules/services/security/crowdsec.nix#L590).

This has been [already found](https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384161176) and fixed in [my PR].

[my PR]: https://github.com/NixOS/nixpkgs/pull/446307

> I think it would be a good idea to convert the writeShellScriptBin into an writeShellApplication. That would mean we could avoid further trouble by putting cscli and pkgs.coreutils into the runtimeInputs and also guaranteeing some correctness by having the shellchecker automatically validate it.

> For example, the following shell application can refer to curl directly, rather than needing to write ${curl}/bin/curl:

https://tornaxo7.de/emojis/pikachu_woah.png This could in fact make the shell scripts a bit more readable. I'll take it. Thank you for pointing it out!

(Sauce: https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeShellApplication)
