From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosOptionsDoc broken documentation example
Date: Sat, 02 Aug 2025 12:07:13 +0000
Message-ID: <430335.c3146464272@nixpkgs.nixlore.dev>
In-Reply-To: <430335@nixpkgs.nixlore.dev>
References: <430335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430335#issuecomment-3146464272
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm partially opening this issue because it's a real shame: It would be great if there was some way to generate documentation for _just_ a given list of (downstream) modules without reproducing (most of) the NixOS manual (or [filtering](https://github.com/openlab-aux/vuizvui/blob/b5b82d3d67a5ea2f720a20fdb72e37ce1b41edd3/release.nix#L191-L192)).

I totally agree, its a pitty. We could maybe move the `pkgsModule` into the base modules list, then the example would at least work as it is if the module only contains `options` declarations.
Meaning the module doesn't try to define config for foreign options declarations, which are not in scope, with empty base module list.

You can make the evalModules more lazy such that it doesn't force any config if the module itself don't eagerly do it.
You need to pass `config._module.check = false;`
