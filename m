From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector: discussion about settings.json
Date: Wed, 04 Feb 2026 02:39:34 +0000
Message-ID: <486751.c3844912779@nixpkgs.nixlore.dev>
In-Reply-To: <486751@nixpkgs.nixlore.dev>
References: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751#issuecomment-3844912779
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like builtins.toJSON does support floats.
```
nix-repl> builtins.toJSON { test = 0.4444; }
"{\"test\":0.4444}"
```
After we write to a file in a derivation, we can no longer parse its contents with Nix, so I think the best way to go about things is to write the config, parse for decimal numbers **that are not enclosed in quotes**, to prevent catching options like `forceAspectRatio`, and add an `f` at the end with shell tools.

If we want to merge new options with the existing default config, we can remove the float notation from the default config, merge it with `jq` and re-add the float notation.
