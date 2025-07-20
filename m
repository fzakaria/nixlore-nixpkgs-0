From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Sun, 20 Jul 2025 05:21:58 +0000
Message-ID: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Like #412029, but different somehow? Idk, this isn't necessarily separate, it doesn't "supersede" that PR~~, but i implemented some code changes in my latest comment, and i'd like to get feedback on it, so it's nice to have a separate code review thing.
(i guess it does supersede it now. and closes #198655)

Mainly, in [this comment](https://github.com/NixOS/nixpkgs/pull/412029/#issuecomment-3093213081), i wrote a bunch about what i thought could be a more ergonomic way to define a KDL document. In this PR, i've also updated the documentation for how to use the KDL format with my changes. However, it is notably quite long! [Previously, i was quite adamant that this KDL format belongs in `pkgs.formats`](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3092406369), but because the documentation i wrote is relatively much longer and i think that the KDL format in particular kinda needs a usage example, it probably no longer belongs in the same section as all the other formats, but i *do* think that documentation does belong somewhere. So, i'm open for suggestions for alternate namespaces [like nezia first suggested here](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3091367448).

# Scope

The commit formatting is currently a bit "unpolished": before this is ever merged (if it is merged), they should all be squashed into a `formats.kdl: init` (or whatever other namespace we decide on). The initial commit that gets merged does not need all the history of our discussions.

The particular way i've implemented some helper types (`uniqFlat{List,Attrs}Of`) by placing them in the format is probably not idiomatic? Like, i recognize this needs to change? But i'm not sure how exactly.

The main thing i want feedback on first is not the specifics of how i've written my library code, but rather, do we think the way i suggest the KDL format be used, is reasonable? At least, for the purposes of `niri` which is the program i maintain a Nix module for, this is exactly what i need and want. Please comment on *how using this is like* when writing a configuration in the style of [the four configs mentioned at the end of this comment](https://github.com/NixOS/nixpkgs/pull/412029/#issuecomment-3090113652). Please comment on the documentation i've written, if it's fundamentally wrong, or my explanations are weird. Please comment on all the user-facing aspects of this.

I also realize (like i've said in the other PR) that long-term, there needs to be a better "extensible" KDL settings-like format. Something where you can define rules for how sections are merged, and then define the config in *multiple locations* and have them merged in an application-specific way. I recognize that this should exist. This PR isn't that. This PR is a foundation for that by making the KDL document format *representable in Nix*. That's all. But i want to make that representation *ergonomic to write*.

# Call for module authors

Also, are there any other modules that currently exist outside of Nixpkgs with a KDL configuration? I genuinely don't know! And I don't know what those applications need. I'm approaching this mainly from the perspective of `niri` (and the needs of [my niri-flake](https://github.com/sodiboo/niri-flake/blob/1663b8f450988a64d9777f377efbd2fd8f3f243b/settings.nix#L3225)), so the "style" of flattening the document and having optional nodes is taken from my existing libraries in that repo. I *think* what i've put together here is sufficiently simple and generic that it's *easy to grasp*, and *useful to most module authors*.

# namespacing

Once the KDL formats are merged and available in stable Nixpkgs, i plan to make use of them in my `niri-flake`. What i want to do, then, is to have my settings module be a standalone thing to import, which you can place manually into your config. It will have a "main" output like `.rendered` which should have a type of "KDL document". I don't really want to have to thread through a `pkgs` instance to make use of the KDL type. This is a primary reason why i'd love to have it in a different namespace.

My settings module *shouldn't* be inherently dependent on any packages: it's just Nix library code, and you're (eventually) supposed to plug in the `.rendered` part from my comprehensive settings mapping, into the `config = ` part of the upstream modules (which exist in `home-manager`? perhaps?). But i do want to make use of the KDL type from Nixpkgs; i don't want to have to reimplement the "splatting" logic in niri-flake just to avoid importing `pkgs` (although i am currently reimplementing it, so?? i can just keep that? it's not a Huge Problem)

# recommended usage patterns

As i said above, i think it's actually really important to have a usage example. Mainly, i want to encourage module authors making use of this format to not name their options `settings`. That should be reserved for an "extensible kdl"-like format, with multi-definition merging.

But what should we call the options? I think for niri, it would make sense to just have a single `config` option, for the entire configuration. Like, the upstream modules (nixpkgs, home-manager, hjem-rum, etc), really don't need to do much: for instance, niri will already read the systemd `Locale1` settings to choose the keyboard layout, so the existing keyboard options *should* just apply without any configuration.

For more complex situations, where a single "config" is not viable, i think `rendered` is a good name for the full config (or for any submodule of it, that can render a "partial" config as a KDL document). That name comes from the fact that it should only be assigned once, in a place where you "render" your Nix options into a single KDL document.

The distinction here is that `config` is for "user-defined" configuration inputs, and `rendered` is for "output" configurations from a Nix module. It's also easy to go from `config` to `rendered` by making a rename `config`->`extraConfig`.

If you have multiple large sections of config, which are mapped to Nix submodules, each dealing with their own bit, it makes sense to render those subsections independently.

So, for instance, a potential way niri-flake could look in the future is to have a top-level `rendered` output like so:
```nix
{
  rendered = [
    cfg.input.rendered
    cfg.layout.rendered

    (map (cfg: cfg.rendered) cfg.spawn-at-startup)

    cfg.debug.rendered
    cfg.extraConfig
  ];
}
```
# "splat"

The above example is also making use of my "splat" functionality, which is maybe not the best name for it? It sounds like it's a language feature, when it's not. But idk what else to call it. In particular, this is not just more ergonomic than having to `++` different parts of the config, but it is also more lazy (as mentioned in my last comment on the other PR). `mkMerge` would also be equally as lazy, but its usage is indistinguishable from defining the config in multiple places, which is a *footgun* when working with raw KDL documents, because implicit concatenation across files is almost never what you want.

The splatting could perhaps be made explicit? I think my code would look uglier then, but i could see use for something like a `lib.mkSplat` that can "splat" multiple list elements, at a single element definition. Currently, list merging allows elements to have `lib.mkIf` and `lib.mkMerge` and if they resolve to no definitions, the element is deleted; otherwise, the definitions are merged as that elemType instead of becoming multiple list elements. But in KDL documents, we want a more "splat"-like behaviour; which is why i implemented that (and *not* in terms of `lib.mkMerge`, because it has different semantics). In regular `listOf`, obviously such a splat would have to be explicit with a `lib.mkSplat`, and if this existed already, i would just use it in my implementation; but since it doesn't, i made it implicit, which *works fine here* because "KDL document in KDL document" can only really mean you want to splat.

Is the splatting actually a good idea? I think it will make using the KDL format a *lot* nicer. I will make extensive use of the splatting in my code. Or whatever we call it.

---

cc @KiaraGrouwstra @nezia1 (the two others who are currently participating in discussion in the other PR)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/426828
base-commit: 9452b028007ef8abf886fecb889202698a830a48
