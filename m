From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 13 Jul 2026 19:44:42 +0000
Message-ID: <490985.c4961966215@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4961966215
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It definitely is only a suggestion. It's just a convenient way of defining mutually-exclusive options at type level (assertions are done there). So you don't have to define them yourself at all.

My bad, I intended to refer to what the LLM originally suggested. I suppose I didn't really make that clear. If attrTags are helpful I'd be happy to use them. Thank you for your input (regardless of the outcome)!

> Actually I find it a bit hard to wrap my head around your truth table, so I'm not 100% sure the example from my last comment is correct. But I think in theory that whole matrix could be expressed by regrouping the possible option combinations into an attrTag (and its sub-options). Options which can go together go into the same tag. Some options may appear in multiple tags (e.g. extraFiles, if I understand it correctly).

I revamped the traefik module such that configuration can happen in a tree - everything boils down to `install.file`, which is passed to the daemon via the `--configfile` flag. 
- The default value of `install.file` is to generate a `json` file from `install.settings`
- `install.settings` is a submodule, which contains options for `providers.file.filename` and `providers.file.directory`
- The two `file` routing providers have default values which take configuration from `routing.*` options

the `routing.*` options act as convenience functions, which accomplish more than simply having the user set `install.settings.providers.file` options directly. If a user wishes to bypass these convenience functions, they can simply  set the option in `install.settings` directly, overriding the default value.
The truth table just shows which options are compatible - if `install.file` is defined, for example, anything in `install.settings` will be ignored - the logic that consumes it has been overwritten.As such, any of the options that depend on `install.settings` (i.e. all of the `routing.*` options) can't be used.
I wrote the module this way so that the logic isn't hidden behind the source code in a `mkIf` statement, which means relying less on perfect written documentation listing every possible scenario, allowing users to easily override/modify the module logic to suit their needs, and (IMO) a more intuitive module that doesn't feel like a black box.
