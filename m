From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 20:55:07 +0000
Message-ID: <513729.rc3144152322@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144067737@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144067737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144152322
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -589,19 +596,19 @@ let
> [...]
> -          buildInputs = elemAt (elemAt dependencies 1) 1;
> -          depsTargetTarget = head (elemAt dependencies 2);
> +          depsBuildBuild = head buildDependencies;
> +          nativeBuildInputs = elemAt buildDependencies 1;
> +          depsBuildTarget = elemAt buildDependencies 2;
> +          depsHostHost = head hostDependencies;
> +          buildInputs = elemAt hostDependencies 1;
> +          depsTargetTarget = head targetDependencies;

I wasn't sure on this (lots of extra variables), but the stats agree with you:
```nix
{
  "attrset": {
    "lookups": -30,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -35
  },
  "memory": {
    "envs": 65880,
    "list": -94624,
    "sets": 0,
    "symbols": 132,
    "values": -321488,
    "total": -350100
  },
  "speed": {
    "primops": -11818,
    "functionCalls": 0,
    "thunksMade": -20093,
    "thunksAvoided": -1232
  }
}
```
Darwin users also get only a single `concatLists`.
