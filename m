From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module system: lib.types.listOf does throw away lib.mkOrder constructs but does not sort its output
Date: Mon, 06 Apr 2026 21:24:50 +0000
Message-ID: <506663.c4195094312@nixpkgs.nixlore.dev>
In-Reply-To: <506663@nixpkgs.nixlore.dev>
References: <506663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506663#issuecomment-4195094312
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be expected. `lib.mkOrder` is for multiple definitions, not values within a definition. I'd argue that even constructing the latter would be nonsensical.

Still, I tried to check where it's coming from, and I only got so far:

https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L1219
`defsSorted` still preserves the `mkOrder` content, so the type merging itself is somehow removing it.
```
[                       
  {
    file = «error: attribute 'file' missing»;
    value = [
      {
        _type = "order";
        content = "second";
        priority = 1500;
      }
      {
        _type = "order";
        content = "first";
        priority = 500;
      }
      {
        _type = "order";
        content = "third";
        priority = 1500;
      }
    ];
  }
  {
    file = «error: attribute 'file' missing»;
    priority = 1500;
    value = [ "last" ];
  }
]
```
