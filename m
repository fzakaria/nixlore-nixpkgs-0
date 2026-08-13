From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Thu, 13 Aug 2026 11:29:04 +0000
Message-ID: <551178.rc3774920918@nixpkgs.nixlore.dev>
In-Reply-To: <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3774920918
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config/nix-unit.nix b/pkgs/test/config/nix-unit.nix
> @@ -0,0 +1,904 @@
> [...]
> +  nixpkgsPath ? ../../..,
> +  pkgs ? import nixpkgsPath { },
> +}:
> +let
> +  lib = pkgs.lib;
> +  system = "x86_64-linux";
> +
> +  evalNixos =

I think this caveat _mostly_ addresses my ownership/scope [concerns](https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3756933676) (or at least, it acknowledges them):

```suggestion
  # Although this test lives in `pkgs`, it happens to be the most convenient place to test how NixOS instantiates Nixpkgs
  evalNixos =
```

Ideally I'd prefer to introduce eval/build tests to `nixos/test`, but I appreciate that's less convenient.
