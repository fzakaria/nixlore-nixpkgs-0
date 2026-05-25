From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stop using `assertMsg`, `throwIf`, `warnIf`, etc in core functions
Date: Mon, 25 May 2026 02:43:31 +0000
Message-ID: <523851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523851
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These functions are my enemies.

# The problem

Take these two alternate versions of a `double` function that's applied multiple times:
```nix
let
  inherit (builtins) isInt genList;
  assertMsg = pred: msg: pred || throw msg;
  goodDoubler =
    x:
    assert isInt x || throw "error message";
    x * 2;
  badDoubler =
    x:
    assert assertMsg (isInt x) "error message";
    x * 2;
  indices = genList (i: i) 100;
in
map goodDoubler indices
```
You would expect these to perform very similarly. But here's a percentage diff going from goodDoubler -> badDoubler (null = no change):
```json
{
  "attrset": {
    "lookups": null,
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "+74.35%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "+23.09%",
    "total": "+27.32%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "+100%",
    "thunksMade": "+1428.57%",
    "thunksAvoided": "+32.79%"
  }
}
```
This is especially a problem if we add extra logic to compute the error messages. If the functions looked like:
```nix
let
  goodDoublerWithLet =
    x:
    assert isInt x
    || throw (
      let
        makeMessage = x: y: z: "error message";
      in
      makeMessage 1 2 3
    );
    x * 2;
  badDoublerWithLet =
    x:
    assert assertMsg (isInt x) (
      let
        makeMessage = x: y: z: "error message";
      in
      makeMessage 1 2 3
    );
    x * 2;
```
Going from `goodDoubler` -> `goodDoublerWithLet` gives us a very small stats diff:
```json
{
  "attrset": {
    "lookups": null,
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+10.1%"
  },
  "memory": {
    "envs": null,
    "list": null,
    "sets": null,
    "symbols": "+0.51%",
    "values": null,
    "total": "+0.07%"
  },
  "speed": {
    "primops": null,
    "functionCalls": null,
    "thunksMade": null,
    "thunksAvoided": null
  }
}
```
But going from `badDoubler` -> `badDoublerWithLet`, our problems get even worse.
```json
{
  "attrset": {
    "lookups": null,
    "merges": false,
    "mergeCopies": false
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": "+9.17%"
  },
  "memory": {
    "envs": null,
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "+18.76%",
    "total": "+7.15%"
  },
  "speed": {
    "primops": null,
    "functionCalls": null,
    "thunksMade": "+93.46%",
    "thunksAvoided": "-24.69%"
  }
}
```

The core issue with assertMsg and similar functions is that they send our error message through a function call, even if the message isn't going to be displayed. This requires a lot of thunk allocation that can be easily avoided. This isn't just significant in theory - a few weeks ago, I made [a commit](https://github.com/nixos/nixpkgs/commit/95a031c36339a349f90c9d949f5c37178af6b351) removing all instances of `assertMsg` from `stdenv.mkDerivation`. Comparing eval stats for pkgs.firefox:
```json
{
  "attrset": {
    "lookups": "-0.01%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-2.38%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": null,
    "total": "-0.21%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-3.82%",
    "thunksMade": "-1.52%",
    "thunksAvoided": "-0.49%"
  }
}
```
3.8% less function calls for all of firefox is nothing to scoff at. And -0.21% of memory saved is still -577kb.

In an ideal world, I'd deprecate these functions. `assertMsg` often ends up taking more characters than just writing it out the long way, and we shouldn't be advertising performance footguns. But it's not like these are the only perf footguns in lib (looking at you, `mapAttrsToList` and `filterAttrs`). I'm also not eager to deal with the bikeshedding or grumbling on a deprecation. For that reason, I'd like to focus on refactoring our core logic to avoid these functions. Doing a quick search, there's lots of usages in lib and fetchers that can be replaced

I'm probably going to end up PRing most of these replacements myself - but I wanted to create an issue explaining my rationale, and recruit other people to help with the refactoring if they're interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523851
