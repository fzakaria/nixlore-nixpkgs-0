From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sun, 07 Sep 2025 12:44:03 +0000
Message-ID: <439871.c3263749173@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263749173
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I am not familar with using plugins in nushell at all, so I have no means to test.

I've included a test for each plugin, so you can build `nushellPlugins.foo.passthru.tests.loadCheck` to test if they work with the current nushell. Here's the command I use to get a nice overview of what does and doesn't work:

```sh
NIXPKGS_ALLOW_BROKEN=1 nom-build -E \
  'with import ./. { config.allowAliases = false; };
   lib.mapAttrs
   (_n: p: p.tests.loadCheck)
   (lib.filterAttrs (_n: lib.isDerivation) nushellPlugins)' \
   --keep-going
```



> * I have no idea if they are actually incompatible to `0.107.0`. If someone can report on this, I can mark those as broken as well, otherwise I would like to keep those three out of this PR.

Generally, every nushell update the plugins become incompatible. They need to be compiled against the exact same version of the API. So you could mark hcl,highlight,units as broken for now so we can call it a day and merge this.

I might figure out a way to patch the plugin sources every update, but it would be better if plugin authors could test and release quickly after a new release of nushell... but from what I've seen nobody is really doing that proactively at all...
