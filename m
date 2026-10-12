From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 22:29:43 +0000
Message-ID: <512785.rc4252891867@nixpkgs.nixlore.dev>
In-Reply-To: <512785.patch.4b976f969cd6@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.patch.4b976f969cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4252891867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found.nix b/nixos/tests/command-not-found.nix
> @@ -0,0 +1,50 @@
> [...]
> +          assertion = config.programs.command-not-found.enable;
> +          message = "command-not-found should be enabled when the database file is present.";
> +        }
> +      ];
> +      programs.command-not-found.dbPath = lib.toFile "fake-db" "";
> +    };
> +
> +  nodes.machineWithoutCommandNotFound = { config, ... }: {

```suggestion
  containers.machineWithoutCommandNotFound = { config, ... }: {
```
