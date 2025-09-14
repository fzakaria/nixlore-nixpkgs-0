From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 17:04:21 +0000
Message-ID: <442886.c3289692387@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289692387
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from when it can't, which is specifically called out as the motivation for this PR:

```
let
  sources = import ./npins;
  nixos = import (sources.nixpkgs + "/nixos")
in
nixos {
  configuration.imports  = [
     { _module.args = { inherit sources; }; }
     { sources, ... }: {
       import = [ sources.modules ];
     }
  ];
}
```

This doesn't work. It can't work. It does work with specialArgs. If specialArgs is niche, why is it exposed in `lib.nixosSystem`? Seems to me it exists to do exactly what this is _trying_ to do. I mean the answer is in the comment you are quoting:

> This should only be used for special arguments that need to be evaluated when resolving module structure (like in imports)

EDIT: fwiw I am happy to be told how I can achieve the above in a different way. I don't want to die on the hill of this patch, I just want a way to have nice configuration with out experimental features.
