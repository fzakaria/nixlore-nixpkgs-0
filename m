From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Wed, 04 Feb 2026 12:36:47 +0000
Message-ID: <485682.c3847195343@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3847195343
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I just spent a while trying to find the quoted warning in upstream nix's source code (it doesn't exist).

From the home-manager issue:

> for some reason it appears only with determinate nix, with usual nix there is no such problem
> --- https://github.com/nix-community/home-manager/issues/7935#issuecomment-3383182397

So it seems detnix has added this "no context store path check" warning as part of https://github.com/DeterminateSystems/nix-src/pull/56

If we want to solve it (we don't have to, it doesn't affect upstream nix), the correct solution is probably to scrub store paths from the JSON string; e.g. using a similar strategy to [`remove-references-to`](https://nixos.org/manual/nixpkgs/unstable/#fun-remove-references-to).

With this in mind I'm tempted to revert https://github.com/NixOS/nixpkgs/pull/485913
