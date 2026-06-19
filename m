From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {luaPackages, vimPlugins}.tree-sitter-<lang>: automatically convert to plugin
Date: Fri, 19 Jun 2026 09:52:46 +0000
Message-ID: <532461.c4750476455@nixpkgs.nixlore.dev>
In-Reply-To: <532461@nixpkgs.nixlore.dev>
References: <532461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532461#issuecomment-4750476455
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would vote for improving the plugin generation instead.

So rather than have `buildNeovimPlugin` convert Lua packages to Neovim plugins, you'd like to parse the rockspec or lux.toml to get dependencies and generate a Neovim plugin from that?

> lux can take a rockspec and output json ?

There is an open issue for something related (https://github.com/lumen-oss/lux/issues/576): parsing a RockSpec and converting it into a lux.toml.
In principle, that could be extended for JSON output (but Nix also has a `builtins.fromTOML`).
The only caveat: lux.toml doesn't curently support platform overrides (those would go in an `extra.rockspec`).
