From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 12:31:16 +0000
Message-ID: <551094.c5240265177@nixpkgs.nixlore.dev>
In-Reply-To: <551094@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#issuecomment-5240265177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They will reject when defined multiple times. No matter what the second definition looks like.
> Right now the second defintion is silently dropped. This is pretty gnarly because nobody predicts the order in which the files and the definitions get loaded. If you happen to have two definitions of say `allowUnfreePredicate` one of them doesn't work. And which one it is - that is basically luck.

I just ran into this, unfortunately. My config now refuses to evaluate despite me having the example set:

```
Alternatively you can configure a predicate to allow specific packages:
  { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "vault"
    ];
  }
```

Before my options are defined like:

```
nix-repl> :p nixosConfigurations.magnesium.options.nixpkgs.config.definitionsWithLocations
[
  {
    file = "/nix/store/acp5pj5zvk38nhx6cm27k45rhcq36zil-source/modules/base.nix";
    value = «lambda @ /nix/store/acp5pj5zvk38nhx6cm27k45rhcq36zil-source/config.nix:1:1»;
  }
  {
    file = "/nix/store/8v42zzwnk2ghb0qc2vbgajvqx32cppkz-source/flake.nix";
    value = «lambda @ /nix/store/acp5pj5zvk38nhx6cm27k45rhcq36zil-source/config.nix:1:1»;
  }
]

nix-repl> :p nixosConfigurations.magnesium.config.nixpkgs.config.allowUnfreePredicate
«lambda allowUnfreePredicate @ /nix/store/acp5pj5zvk38nhx6cm27k45rhcq36zil-source/config.nix:79:26»

```

after they are 
```
nix-repl> :p nixosConfigurations.magnesium.options.nixpkgs.config.definitionsWithLocations
[
  {
    file = "/nix/store/lhggxxbz8rwch06hmwnmpi1zhc0dbl6a-source/modules/base.nix";
    value = «lambda @ /nix/store/lhggxxbz8rwch06hmwnmpi1zhc0dbl6a-source/config.nix:1:1»;
  }
  {
    file = "/nix/store/wh7d4wxkmafvavcih7zbhrawnglvcynm-source/flake.nix";
    value = «lambda @ /nix/store/lhggxxbz8rwch06hmwnmpi1zhc0dbl6a-source/config.nix:1:1»;
  }
]

nix-repl> :p nixosConfigurations.magnesium.config.nixpkgs.config.allowUnfreePredicate
«lambda allowUnfreePredicate @ /nix/store/lhggxxbz8rwch06hmwnmpi1zhc0dbl6a-source/config.nix:79:26»
```

I do not know why the source hashes are different. They are from the same repo, just that modules/base.nix is included from the nixosConfiguration through some imports = [], both places contain `config = import ./config.nix;` or config = import ../config.nix;`.

I have reverted the other PR locally already.

I really want this to finally land, so if there is something I can do to help out with this, please let me know.
