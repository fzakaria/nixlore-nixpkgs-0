From: "BloodStainedCrow" <BloodStainedCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling lfs for flake calculates incorrect narHash
Date: Thu, 26 Feb 2026 14:19:28 +0000
Message-ID: <494384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494384
X-GitHub-Login: BloodStainedCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [flake.nix](https://github.com/BloodStainedCrow/FactoryGame/blob/master/flake.nix), which enables git-lfs for itself:
```nix
inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-codium.url = "github:nixos/nixpkgs?ref=91c9a64ce2a84e648d0cf9671274bb9c2fb9ba60";
    [...]
  };
inputs.self.lfs = true;
outputs = [...];
```
After adding it to the inputs of another flake:
```nix
inputs = {
  factory_game = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "git+https://github.com/BloodStainedCrow/FactoryGame.git?ref=master";
  };
};
```
(Note: Using `git+` instead of `github:` since the latter does not support lfs)

and then building this flake, immediately results in a narHash mismatch:

Full error
```
error: mismatch in field 'narHash' of input '{"__final":true,"lastModified":1771523185,"lfs":true,"narHash":"sha256-gEG1QSb7jOx8WFUXHyo0shXSK7JsKrQkxvFhoazmLwE=","ref":"master","rev":"0ffa7000cd403156dc2236296d29d738fc10d8e4","revCount":304,"shallow":true,"type":"git","url":"https://github.com/BloodStainedCrow/FactoryGame.git"}', got '{"__final":true,"lastModified":1771523185,"lfs":true,"narHash":"sha256-2Z42B+0IgrugH15YeLn64gc53v598ogSNsDBxhh8WwU=","ref":"master","rev":"0ffa7000cd403156dc2236296d29d738fc10d8e4","revCount":304,"shallow":true,"type":"git","url":"https://github.com/BloodStainedCrow/FactoryGame.git"}
```
My guess is that the initial calculation does not take lfs into account.

This is fixable by adding to `&lfs=1` the input url.
Ideally the user of a flake should not need to know whether it is using git-lfs at all, but if this is working as intended, nix should at least show a better error message, hinting users to the correct solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494384
