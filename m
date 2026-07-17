From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: fix crash and unbreak default-python build
Date: Fri, 17 Jul 2026 14:18:01 +0000
Message-ID: <542747.r4723466325@nixpkgs.nixlore.dev>
In-Reply-To: <542747@nixpkgs.nixlore.dev>
References: <542747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542747#pullrequestreview-4723466325
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested in production using:

```nix
    # flake.nix
    inputs.fixed-mautrix-telegram = {
      url = "github:luochen1990/nixpkgs/mautrix-telegram-importlib-resources?dir=pkgs/by-name/ma/mautrix-telegram";
      flake = false;
    };
```

```
  # configuration.nix
  services.mautrix-telegram = {
       package = pkgs.callPackage "${flakes.fixed-mautrix-telegram}/package.nix" { };
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
