From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sun, 08 Mar 2026 06:39:34 +0000
Message-ID: <497541.c4018500250@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4018500250
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why "extraExtraLibs"? That seems like a super weird name. Is this a convention of some kind?

No, I was taking inspiration from `extraSpecialArgs` in the home-manager flake, and agree that it is not very explanatory.

> If not and it can be whatever, i highly prefer something like "addonLibs". Makes it clear what its for, isn't close to the unrelated other group of things.

👍

> But yes, i agree this is more hack than a clean solution. I would prefer to package addons, but i dont use any of them. So if anyone here does and wants them packaged, let us know, give us a list of addons worth packaging.

I don‘t know enough about the Nix language to do that myself, but the addon “store” (see below) should be a good guide. However, addons are installed per-user in `~/.local/share/EDMarketConnector/plugins`, so the actual installation might be something for home-manager. That module then collects the requirements from the plugin derivations (which expose them as extra properties) and again produces an overridden `edmarketconnector`.

> How does the new addon store in EDMC affect this btw? i vaguely read that people can register their plugins to show up in EDMC with easy downloads as well. Not sure if that means they come in a format that requires no further attention or if we still have to package the libraries in the nix package.

Currently, the store simply provides links to the GitHub repositories. Plugins are distributed as zipped folders containing a `load.py` script, supplementary data, and optionally `requirements.txt` for `pip`.
EDMC itself does not do any kind of dependency resolution (BioScan and Pioneer depend on a common database), but this is also something we could do.
