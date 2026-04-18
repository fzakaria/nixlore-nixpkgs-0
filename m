From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: set `dontVersionCheck = true;` for darwin
Date: Sat, 18 Apr 2026 13:54:45 +0000
Message-ID: <508606.c4273824502@nixpkgs.nixlore.dev>
In-Reply-To: <508606@nixpkgs.nixlore.dev>
References: <508606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508606#issuecomment-4273824502
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpv-unwrapped currently failed to build on Hydra nixpkgs-25.11-darwin branch https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/mpv-unwrapped.aarch64-darwin:

```
Executing versionCheckPhase
Did not find version 0.41.0 in the output of the command /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --help

Did not find version 0.41.0 in the output of the command /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --version
```

but build fine on my local machine.

success 2026-03-07 e3dc44fc3cfc7f5e8d96f6cfc87eeb26a324164a https://cache.nixos.org/log/w1nhlks8qqdswfp1qbk59vs0rh40zn40-mpv-0.41.0.drv
fail 2026-04-06 36643231654bc49df94fcaceb65827b1d9080d75 https://cache.nixos.org/log/p02xnlblgbwnaglzfv0iamq1mx2gann2-mpv-0.41.0.drv

Notice there is not output of `mpv --help` and `mpv--version`

Seem similar to the code sign problem? See https://github.com/NixOS/nixpkgs/issues/208951 and https://github.com/NixOS/nixpkgs/issues/507531
