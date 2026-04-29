From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Wed, 29 Apr 2026 06:51:00 +0000
Message-ID: <512785.rc3159091816@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc3157679893@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc3157679893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r3159091816
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -56,37 +56,53 @@ in
> [...]
> +          - Minimal profile uses mkDefault (priority 1000).
> +
> +          We want this option to take precedence over command-not-found's option default (<1500),
> +          and minimal profile to take precedence over this (>1000).
> +        */
> +        enable = lib.mkOverride 1100 (builtins.pathExists cfg.dbPath);
>          dbPath = pkgs.path + "/programs.sqlite";
> +        package = commandNotFound;

I found an easier way to test which doesn't require exposing the package.
