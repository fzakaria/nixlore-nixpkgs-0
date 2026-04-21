From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Tue, 21 Apr 2026 14:51:09 +0000
Message-ID: <509615.rc3118310725@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3117257738@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3117257738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3118310725
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -17,34 +17,38 @@ let
> [...]
> +
> +      vmMachineNames = lib.attrNames config.driverConfiguration.vms;
> +      containerMachineNames = lib.attrNames config.driverConfiguration.containers;
> +
> +      theOnlyMachine =
> +        let
> +          exactlyOneMachine = lib.length (lib.attrValues config.nodes) == 1;
> +          allMachineNames = map (c: c.system.name) (lib.attrValues config.allMachines);

co-authored-by: needs a hyphen but thanks.
