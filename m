From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tests: Use autoFormat
Date: Sun, 24 Aug 2025 18:58:45 +0000
Message-ID: <434312.rc2296771102@nixpkgs.nixlore.dev>
In-Reply-To: <434312.patch.ec44a39a389c@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev> <434312.patch.ec44a39a389c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312#discussion_r2296771102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -477,7 +466,17 @@ in
> [...]
> +      type = types.listOf (
> +        types.coercedTo types.ints.positive (size: { inherit size; }) (
> +          types.submodule {
> +            options.size = mkOption {
> +              type = types.ints.positive;
> +              description = "The size of the disk in MiB";
> +            };
> +            options.driveConfig = driveOptions;

Use a submodule here.
