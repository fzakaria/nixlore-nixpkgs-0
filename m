From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Wed, 22 Oct 2025 23:23:01 +0000
Message-ID: <437073.c3434518298@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3434518298
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some people might want to keep using a config file from a dockerized installation, or a directory full of them - it's supported upstream, so why arbitrarily limit that?

No, no. We're not limiting anything. I'm saying that if we have an option that can accept an infinite number of files and settings that will be transpiled into a config file by Nix, we don't need separate options to configure a random separate configuration file that is not as extensible.

If a user has a single non-declarative file they want to add to the config, they simply use `dynamic.files."10-my-config".file = "/path/to/file";`. If they have a whole directory full of them, all they need to do is set `dynamic.directory = "/path/to/dir";`.

This has the benefit of working with mixed setups, so you can set the directory to a directory full of config files, add a new `dynamic.files."11-extra-file".file` from elsewhere that will be linked to your directory, and use the `dynamic.files."12-nix-config".settings` to add more settings using Nix while also keeping everything that's not configured declaratively.

> Writing some nixos tests to verify that configurations are loaded correctly might be a good idea. They may not be as useful on an ongoing basis (the file provider is unlikely to change significantly), but it may be helpful to have the test framework in place in case bug reports start coming in once this gets merged.
> * I'm thinking just a simple proxy and then query the API to ensure the config is loaded

I would welcome contributions on this front. NixOS tests are not my strong suit.

> Again regarding the different config methods, it might be helpful to create a compatibility matrix so we're all on the same page about what assertions to make and edge cases we need to catch regarding dynamic, static, and plugins

The only thing to consider is that if you're using `static.file`, all other options (`dynamic.*`, `plugins` and `static.settings`) are disabled. Everything else works together.

> `dynamic.settings` should probably be set to a path under /run in the static config so it can be reloaded similar to `extraFiles`, and just symlink the store path there

I'm not sure what you mean by that. `dynamic.files."name".settings` is an attribute set that generates a file using the JSON builder. I haven't figured out how we're going to merge random non-declarative files with declaratively-generated files in an user-specified directory, but `symlinkJoin` is probably the easiest way if there's only `settings` and no `directory`, and systemd tmpfiles if random files or custom directories are involved.
