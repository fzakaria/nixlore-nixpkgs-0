From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sun, 29 Mar 2026 01:20:11 +0000
Message-ID: <502944.c4149175129@nixpkgs.nixlore.dev>
In-Reply-To: <502944@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#issuecomment-4149175129
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for implementing this. This has bugged me for a long time but I didn't really know how to use jq, so I never did so myself.

Feel free to ping me if there's ever anything related to *jq* which could use improvements.
I like using it, so I'd be happy to help (and I do understand that it is pretty complex at times, so I fully understand hesitating in that regard ^^).

> Do you think that jq's merge behaviour could be different from Nix's `lib.recursiveUpdate`? I would find that surprising.

After reading up on *recursiveUpdate* in detail I don't think there's anything worth noting.
My primary worry was about merging for non-object non-scalars, i.e. merging arrays contained within objects, however those worries seem to have been unfounded.

example object merging
Given the following two objects:
```json
{
  "foo": {
    "bar": [
      {
        "baz": "quux"
      }
    ]
  }
}
```
```json
{
  "foo": {
    "bar": [
      {
        "test": 123
      }
    ]
  }
}
```
I thought that maybe we'd get a result with two elements, but it's a strict "take the latter value" for each implementation:
```console
% nix eval --json --impure --expr "let lib = import <nixpkgs/lib>; input = builtins.elemAt (builtins.fromJSON $(jq -cn '[ { foo: { bar: [ {baz: "quux"} ] } }, { foo: { bar: [ { test: 123 } ] } } ] | tojson')); in lib.recursiveUpdate (input 0) (input 1)" | jq
{
  "foo": {
    "bar": [
      {
        "test": 123
      }
    ]
  }
}
```
```console
% jq -n '[ { foo: { bar: [ {baz: "quux"} ] } }, { foo: { bar: [ { test: 123 } ] } } ] | .[0] * .[1]'
{
  "foo": {
    "bar": [
      {
        "test": 123
      }
    ]
  }
}
```
And now that I thought about it some more my primary concern about merging has been about the NixOS module side of things (i.e. *mkIf* and friends), but since the `cfg.settings` value is used for the recursive update, I don't think that matters either since it's already the fully merged value at that point.
Which also means that before _and_ after this commit there's no way to "unset" values other than overwriting them with *null* or something.

ramble about potential changes
As mentioned in the commit message and PR OP, there'd be the option of generating an init looking kinda like this:
```bash
ipfs config set --json Swarm.DisableNatPortMap true
ipfs config set --json Mounts.IPFS '"/ipfs"'
ipfs config set --json Mounts.IPNS '"/ipns"'
```
(coincidentally this would get rid of *jq* as a dependency)

Then you could also do `ipfs config set --json API.HTTPHeaders '{"Foo":"bar"}'` to overwrite a full section in case you want to make sure it doesn't contain things you don't want it to contain.
This could then use the *mkOrder* magic on the Nix side of things to order those in a way that more important settings are set later, overwriting the earlier ones (read: defaults could come early so they can be overwritten by user provided settings and such).
However *mkOrder* has the same issues as most other merging configuration formats of not being able to remove settings, so if you wanted to keep an earlier default you have no way of removing the intermediary thing that overwrites it, instead having to repeat the default later on (though you can technically access *options* – rather than *config* – to get access to those settings for DRY reasons, but that's not too pretty ^^").

If you really wanted to you could even go as far as making the value something like:
```nix
[
  (lib.mkOrder 500 { set."Swarm.DisableNatPortMap" = true; })
]
```
The `set` attr could then also allow other magic such as `{ profile = "server"; }` to crowbar an `ipfs profile apply` in there.

Other than that you can have `lib.mkForce []` for the entire set of settings, effectively making the configuration stateful since it prevents any configurations from being set by the init, leaving it up to the user to do that.

However this radical change of configuration format does both abandon the *settings* format style approach, as well as bring breaking changes for virtually all users of the module.
It also makes the entire configuration stateful in that removing a setting from the NixOS configuration doesn't actually remove it from the daemon at runtime.
Then again this is somewhat required for some parts of the configuration, namely the underlying storage; right now the only way to use *badgerds* is either a whole lot of copy&paste, or using the *badgerds* profile for the *defaultConfig* derivation where the latter doesn't allow any adjustment of parameters below *Datastore.Spec*.
Given how *kubo* behaves having *some* state may actually be a good thing, despite state being (generally speaking) a pain to work with, and NixOS blissfully avoiding it for the most part.

And as the pros and cons are very much subjective I'm just throwing this out as an idea.
Getting the two sides (Nix and kubo) to play nice with one another is kind of difficult and depends heavily on your configuration.

> Some small suggestions but this already looks good.

Applied them all.
