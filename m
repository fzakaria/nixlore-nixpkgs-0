From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Mon, 21 Jul 2025 22:28:22 +0000
Message-ID: <426828.c3099630626@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3099630626
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As i said above, i think it's actually really important to have a usage example. Mainly, i want to encourage module authors making use of this format to not name their options `settings`.
> 
> I personally don't agree with this. `settings` is standard naming for nearly all modules. Just look up settings on your nixos options searcher of choice and you will find thousands of results. I don't see a reason to break this standard for specifically this format.

As [i've explained in detail](https://github.com/NixOS/nixpkgs/pull/412029/#issuecomment-3090113652), KDL *is* different in a way that matters a *lot* for Nix, and completely shatters what is expected by `settings`: the toplevel composition primitive is an *ordered list*, and `evalModules` just doesn't deal with that, when individual elements need to be merged. (which is why this PR, compared to the last one, *explicitly prevents accidentally merging multiple disjoint definitions*)

`settings` is standard for formats that play nicely with `evalModules`, which is fundamentally based on attrsets. `settings` is an attrset that can be inspected and you can easily extract its values, like `config.services.meilisearch.settings.http_addr`. KDL documents are not as easily consumable in this way: list accessing in Nix is awkward, and whether order matters or how an option is structured, is very application dependent. (like i said, it would be interesting if we could do something with KDL schema or KDL queries down the line; to make it easier to "extract" parts of a config this way and bring it to parity with attrsets; but it's way out of scope for this initial implementation)

I also wish to, at some point, support something that allows you to define *how to merge KDL documents*. I think of this as "extensible KDL": a more flexible, fully-fledged, fits-in-a-module-no-questions-asked, alternative to `formats.kdl`, which builds on and lowers into the primitives created here. I want to reserve the `settings` name for *that*.

It's also common to make `settings` a submodule and have some suboptions visible in the manual: That is **absolutely not** going to be supported by this KDL implementation (because it's not an attrset-composed type)

(and, on a more personal note, [this is `programs.niri.settings`](https://github.com/sodiboo/niri-flake/blob/main/settings.nix) and i don't want that to be occupied by an *objectively less flexible* just-KDL config option in NixOS or home-manager)

`config` is a standard name for anything that doesn't play as nicely with `evalModules`. Just look up `config` on any of the same search engines, and you will find *more* results than `settings`. It's undeniable that in NixOS, `config` is *the* standard name for an "opaque" configuration value, that can usually only be defined once (including a common variation called `configFile`), and once defined, cannot really be inspected. KDL fits much more closely into that description, than what users expect of `settings`. This is also why i think it might be worth putting in a different namespace (`pkgs.formats.*` generally deals with "settings"-like types); i just don't know where else to put it in that case.
