From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: support initial maintainer
Date: Tue, 21 Jul 2026 13:41:03 +0000
Message-ID: <544218.c5034769266@nixpkgs.nixlore.dev>
In-Reply-To: <544218@nixpkgs.nixlore.dev>
References: <544218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544218#issuecomment-5034769266
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run /home/teto/nixpkgs#luarocks-packages-updater -- --debug DEBUG add --maintainers teto ai.nvim` worked .

One problem that predates the PR (so not blocking): is that we dont have help for subcommands, which makes `--maintainers` not easily discoverable.

```
nix run /home/teto/nixpkgs#luarocks-packages-updater -- --debug DEBUG add --help

usage: luarocks-packages-updater add [--maintainers MAINTAINERS] add_plugins [add_plugins ...]
luarocks-packages-updater add: error: the following arguments are required: add_plugins
```

`--maintainers` appears in the error but ideally we would display a proper help. Also `add_plugins` is not the clearest meta name. `PLUGIN_TO_ADD`would be clearer.
