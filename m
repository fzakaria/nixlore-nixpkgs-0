From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 23 Feb 2026 17:51:14 +0000
Message-ID: <493229.c3946354398@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#issuecomment-3946354398
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's still useful to introduce a [nixpkgs.source](https://github.com/NixOS/nixpkgs/pull/373201/changes/2fc8514aeddf9858040ade269193bd85323bda62) option, so that we can set the `<nixpkgs>` in NIX_PATH, similarly to flakes.

Otherwise, I need to do something like this, which is a bit cumbersome:
```nix
let
  nixpkgs = builtins.fetchTarball { ... };
in
  import "${nixpkgs}/nixos"
    { configuration =
      { imports = [ ./configuration.nix ];
        nix.nixPath =
          [ "nixos-config=${toString ./configuration.nix}"
            "nixpkgs=/run/current-system/nixpkgs"
          ];
        system.systemBuilderCommands = "ln -s ${nixpkgs} $out/nixpkgs";
      };
    }
```
