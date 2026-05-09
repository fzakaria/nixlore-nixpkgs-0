From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sat, 09 May 2026 16:56:52 +0000
Message-ID: <481379.c4413052526@nixpkgs.nixlore.dev>
In-Reply-To: <481379@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#issuecomment-4413052526
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, here's a stats comparison with the `listFilesRecursive` version for finding all the nix files in nixpkgs:
```sh
NIX_SHOW_STATS_PATH=nocond.json NIX_SHOW_STATS=1 nix eval --expr 'let lib = import ./lib; in builtins.filter (path: lib.hasSuffix ".nix" (toString path)) (lib.filesystem.listFilesRecursive ./.)' --impure
```
And the `listFilesRecursiveCond` version:
```sh
NIX_SHOW_STATS_PATH=cond.json NIX_SHOW_STATS=1 nix eval --expr 'let lib = import ./lib; in builtins.length (lib.filesystem.listFilesRecursiveCond ./. (lib.hasSuffix ".nix"))' --impure
```
We get a gorgeous stats diff:
```json
{
  "attrset": {
    "lookups": "-28.23%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": "-34.97%"
  },
  "memory": {
    "envs": "-31.93%",
    "list": "-26.25%",
    "sets": "-49.88%",
    "symbols": "-0.07%",
    "values": "-16.97%",
    "total": "-27.93%"
  },
  "speed": {
    "primops": "-29.33%",
    "functionCalls": "-56.69%",
    "thunksMade": "+9.72%",
    "thunksAvoided": "-29.04%"
  }
}
```
And an execution time of 0.85 seconds vs 1.21 seconds.
