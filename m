From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: remove a no-op extendModules
Date: Mon, 27 Jul 2026 19:39:20 +0000
Message-ID: <539159.r4790842515@nixpkgs.nixlore.dev>
In-Reply-To: <539159@nixpkgs.nixlore.dev>
References: <539159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539159#pullrequestreview-4790842515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks things, sadly, in a couple ways. I found these through diffing NixOS configs and grepping about.

## `inheritParentConfig`

It breaks `specialisation.<name>.inheritParentConfig = false`.

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/nixos/modules/system/activation/specialisation.nix#L1-L8

This module takes `noUserModules` as a module argument and uses `noUserModules.extendModules` to build a from-scratch system when the specialisation opts out of inheriting the parent config.

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/nixos/modules/system/activation/specialisation.nix#L56-L61

Any PR removing `noUserModules` has to deal with `inheritParentConfig` in some way.

## Module ordering

Module ordering changes even for ordinary configs that don't set `inheritParentConfig`. Previously user modules were appended by `extendModules` (after `extraModules`/`pkgsModule`); now they're spliced between `baseModules` and `extraModules`.

Merge order of list options follows module order -- and I confirmed `environment.systemPackages` comes out in a different order under the PR. That reorders system-path, which changes real systems' PATH precedence.

I'm amenable to changing this order -- like everything in nixpkgs, it's one PR away from being changed -- but it's not a "remove no-op" sort of thing to do.
