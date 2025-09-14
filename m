From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 17:29:16 +0000
Message-ID: <442886.c3289708607@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289708607
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If specialArgs is niche, why is it exposed in `lib.nixosSystem`?

Dunno, I wasn't using nixos [in 2015 when it was introduced](https://github.com/NixOS/nixpkgs/commit/b13cb5461433ccf7ae1a2e8d2691c3111441e984). Doesn't mean I think it's a great design pattern to have two things that do almost the same thing with slightly different nuances, nor do I want to encourage it.

Your example isn't valid syntax but whatever, I'll assume you meant

```nix
let
  sources = import ./npins;
  nixos = import (sources.nixpkgs + "/nixos");
in
nixos {
  configuration.imports = [
    { _module.args = { inherit sources; }; }
    (
      { sources, ... }:
      {
        imports = [ (import sources.modules) ];
      }
    )
  ];
}
```

which infrecs. But `sources` is already in scope due to the earlier binding, so you could write

```nix
let
  sources = import ./npins;
  nixos = import (sources.nixpkgs + "/nixos");
in
nixos {
  configuration.imports = [
    { _module.args = { inherit sources; }; }
    {
      imports = [ (import sources.modules) ];
    }
  ];
}
```

EDIT: I'm also just... not convinced of the intent to put modules into module args. Which is why I wouldn't.
