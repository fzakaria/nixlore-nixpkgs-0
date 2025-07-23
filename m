From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 17:49:48 +0000
Message-ID: <426828.c3109563628@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109563628
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib` shouldn't depend on `pkgs`.

I meant to put the `type` ("KDL document" option type) and `node`/`typed` helpers, in `lib`, and defer the conversion of "KDL-in-Nix representation"->"KDL text in a file" to something under `pkgs`.

something roughly shaped like that:

```nix
{ lib, pkgs, config, ... }:
{
  options.foo = lib.mkOption { type = lib.kdl.document; };
  config.services.foo.environment.ConfigFile = pkgs.writers.writeKDL { version = 2; document = config.foo; };
}
```

in particular, for *my* pet project `niri-flake` which has a comprehensive mapping of niri settings to idiomatic Nix modules, i'd like to introduce a "niri settings" module eval context, which only relies on `lib` and returns something that can be put into the `kdl.document` type. it doesn't require any packages by itself, and doesn't depend on `writeKDL`.

> Unless the plan is a nix impl of `toKDL`.

This is doable. [i do that](https://github.com/sodiboo/niri-flake/blob/fdeb0c5367f6e183f19ee1521644cb0440582bde/kdl.nix#L33-L107). [home-manager does that](https://github.com/nix-community/home-manager/blob/3641df95becab34d2d7a221218091c2cea2d9c2e/modules/lib/generators.nix#L63-L210) (both of those are specialized to niri and zellij though, respectively, i believe). [I brought it up in v1 of this pull request](https://github.com/NixOS/nixpkgs/pull/295211#issuecomment-1997189500). We chose not to do it, mainly because there are few benefits, and other formats don't do this.

I also believe it could potentially contribute significantly to eval performance: Serializing something in pure Nix and leading to a large resulting string with many intermediate steps, could cause a lot allocations and generally just more eval steps. I haven't benchmarked this, so i can't prove that it would be slower than the overhead of one derivation; but a derivation would be cached as long as the config doesn't change.

Multiline KDL strings are kinda painful/ugly to serialize, and it'd be nicer to not have to think about them. Some strings can also be unquoted and inserted plainly in the document. `jsonkdl` (which is what we have currently settled on) just uses `kdl-rs` to autoformat documents, which includes a *correct* plain string handling.

Here's a snippet to compare what i currently do, vs what this PR outputs:

```nix
let
  system = builtins.getFlake "github:sodiboo/system/25859a4e39cf5162181891b12de9d40d60e5ba6b";
  cfg = system.nixosConfigurations.sodium.config.home-manager.users.sodiboo.programs.niri;
  nixpkgs = builtins.getFlake "github:sodiboo/nixpkgs/8da1c40e305346f5aa5b714096f9b8e59626e5bb";
  pkgs = nixpkgs.legacyPackages.x86_64-linux;

  # my serialization can't handle `type` so i use this for the example
  node = system.inputs.niri.lib.kdl.node;

  config' = [
  	(node "example_node" ["it has a plain-string-compatible name"] [])
  	(node "-" ["this-is-plain-in-v2"] [])
  	(node "long multiline configuration" [cfg.settings.animations.window-resize.custom-shader] [])
  ]
  # would you like to see my entire niri configuration, for an extensive real-world example?
  # ++ cfg.config
  ;
  
  current = pkgs.writeText "config.kdl" (system.inputs.niri.lib.kdl.serialize.nodes config');
  pr-v1 = (pkgs.formats.kdl {version = 1;}).generate "config.kdl" config';
  pr-v2 = (pkgs.formats.kdl {version = 2;}).generate "config.kdl" config';
in

pkgs.runCommand "configs" {} ''
  mkdir $out

  ln -s ${current} $out/current.kdl
  ln -s ${pr-v1} $out/pr-v1.kdl
  ln -s ${pr-v2} $out/pr-v2.kdl
''
```
Note that home-manager's `toKDL` is not included in the comparison: it is fundamentally incompatible with the schema that my serializer and this PR uses; it cannot actually represent all KDL documents, as it assumes nodes in a document have unique names and order doesn't matter (both of which don't hold for niri)

You'll notice that e.g. my serializer's plain-string detection is incomplete on `example_node`. Also, the `kdl-rs` autoformat doesn't really format mutliline strings very well, but neither does mine, so it's okay. You'll also notice that every node has empty children in the jsonkdl output. This can be fixed in `jsonkdl`, we didn't really decide on anything, but it was brought up [here](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3076437961).
