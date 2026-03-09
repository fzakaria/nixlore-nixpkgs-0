From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Mon, 09 Mar 2026 07:32:35 +0000
Message-ID: <497541.c4021740876@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4021740876
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here‘s what I found:

Let `PNAME` be "EDMarketConnector" (forks can change it).
Let `APPDIR` be `$XDG_DATA_HOME/$PNAME`, with `XDG_DATA_HOME` defaulting to `~/.local/share`.

On startup, EDMC loads its config from `$APPDIR/config.toml`, and *reloads* it with the path specified by the `--config` flag, if it exists.
Then, it loads its core plugins from inside the bundle, and external plugins from the directory defined in the config as `plugins` (by default `$APPDIR/plugins`).
Again: **No dependency resolution is performed.** Any plugin with a missing dependency (either another plugin or a PyPI package) will **fail to load**.

We, as packagers, need to ensure the following:

1) All Plugins need to be in the directory specified by the config. There sadly seems to be no means of *extending* the config, only replacing it entirely.
  I don't know if EDMC follows symlinks for this, may be worth checking.
2) Python packages required by the plugins need to be in EDMC's Python environment (that is what this PR adresses).

The first point seems go either require a filesystem wrapper, a home-manager module, or a feature within EDMC to add extra plugin directories with command line flags. (This might actually be the easiest solution.)

In my understanding, the second point requires *some kind* of wrapper around EDMC. This PR makes it easier to just add packages, as otherwise users need to override the entire `python3` input. (Correct me if I'm wrong.)

---

The addons I use are:
- BioScan (requires ExploData)
- NeutronDancer
- Pioneer (requires ExploData)
- ExploData (requires `python3.pkgs.sqlalchemy`)
- docking_denied_reason

The full list can be found at <https://github.com/EDCD/EDMC-Plugin-Registry/tree/main/plugins> (there are around 15). Each plugin is defined in a JSON file. This file, among other things, defines a repo URL, name, description, **but no dependencies**.

My idea would be a function that mirrors this structure, adding dependency information, so plugins can be defined easily. Then, these store paths need to be made available to EDMC in some way, while keeping GUI configurability by default (so no `--config`).
