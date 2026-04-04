From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module system: lib.types.listOf does throw away lib.mkOrder constructs but does not sort its output
Date: Sat, 04 Apr 2026 15:56:59 +0000
Message-ID: <506663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506663
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(No issue template felt appropriate for reporting an issue against the module system, so I hope this is okay.)

## Problem

When supplying a list where some elements have `mkOrder` to an option with type `types.listOf`, the `mkOrder` construct is dissolved while the outputted list is not sorted according to that order.

## Steps to Reproduce

Run `nix eval --file` against the code of this file

File Content
```nix
let
  lib = (import <nixpkgs> { }).lib;
  myModule =
    {
      config,
      ...
    }:
    {
      options = {
        merged = lib.mkOption {
          type = lib.types.str;
        };
        items = lib.mkOption {
          type = lib.types.listOf lib.types.str;  # or .raw
        };
      };
      config = {
        merged = builtins.concatStringsSep ", " config.items;
        items = lib.mkMerge [
          [
            "second"
            (lib.mkBefore "first")
            "third"
          ]
          (lib.mkAfter [ "last" ])
        ];
      };
    };
  evaluated = lib.evalModules {
    modules = [ myModule ];
  };
in
evaluated.config.merged
```
## Expected Behavior

This is the point where I am not sure, either:
1. `listOf` supporting `mkOrder` should return: `"first, second, third, last"`
2. `listOf` not supporting `mkOrder` should give `str` the value `{ _type = "order"; content = "first"; priority = 500; }` and `str` on the other hand should then throw an error because that is not a string.
    - to expand on that: `lib.types.str.check (lib.mkBefore "first")` evaluates to `false`
    - and to verify that it is `listOf` doing it "wrong" I also checked it with the subtype `raw` showing the same behavior
    - and `(lib.types.listOf lib.types.raw).merge [ ] [ { value=[ "second" (lib.mkBefore "first") "third" ]; } ]` evaluates to `[ "second" "first" "third" ]`

## Actual Behavior

It returns: `"second, first, third, last"`.

## Additional Info

I’m not sure which of these 2 behaviors is the "expected" one, as I have not found a documentation mentioning either. I’m open to both answers, but for both, the current implementation behaves weird IMO.

I know that `mkOrder` is mainly intended to work for several definitions & that above there is only one definition. But if `listOf` is not expected to support `mkOrder`, then why does it just silently remove its construction without giving its subtype the change to throw an error.

Also, it would be cool if `listOf` would support `mkOrder` natively, but given one can workaround that easily with `mkMerge`, I do not think this is strictly necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506663
