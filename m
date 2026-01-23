From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:20:30 +0000
Message-ID: <478109.rc2720804364@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.184674895eba@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.184674895eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720804364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -34,16 +37,28 @@ let
> [...]
>    vmMachineNames = map (c: c.system.name) (lib.attrValues config.nodes);
> +  containerMachineNames = map (c: c.system.name) (lib.attrValues config.containers);
> +  allMachineNames =
> +    let
> +      overlappingNames = lib.intersectLists vmMachineNames containerMachineNames;
> +    in
> +    assert (
> +      lib.asserts.assertMsg (overlappingNames == [ ]) "vm names and container names must not overlap"

Maybe write out the overlapping names in the error message now that we've computed it already?
