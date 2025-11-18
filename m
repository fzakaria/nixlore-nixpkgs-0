From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Tue, 18 Nov 2025 00:08:01 +0000
Message-ID: <461348.c3544405301@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3544405301
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default priority is 5.
ncurses in core packages has priority 8
https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/nixos/modules/config/system-path.nix#L48
propagated packages have priority 1000+
https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/pkgs/build-support/buildenv/builder.pl#L242

i guess that's why the one from ncurses takes precedence. tho i dont have much context to say whether it's intentional. should we simply include terminfo of terminal emulators in `out` instead of propagating them through `terminfo`?

but yes, installing  terminfo explicitly is a valid workaround (so they have priority 5, higher than ncurses).
