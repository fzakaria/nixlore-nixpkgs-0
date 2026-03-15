From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 15 Mar 2026 10:18:59 +0000
Message-ID: <478109.rc2936550964@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2936550964
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -109,15 +154,16 @@ in
> [...]
>  
>      nodes = mkOption {
>        type = types.lazyAttrsOf config.node.type;
> +      default = { };
>        visible = "shallow";
>        description = ''
> -        An attribute set of NixOS configuration modules.
> +        An attribute set of NixOS configuration modules representing QEMU vms that can be started during a test.

This isn't something that needs to happen in this PR but perhaps worth thinking about early:

Once the early kinks of the container backend are ironed out, we probably want to have containers become the default backend. For that we'd need to explicitly declare the tests which rely on hardware virtualisation as such.

I'd prefer if "nodes" was kept as an abstract option to declare multiple NixOS systems without needing to declare the technical detail of how they're implemented. I'd also prefer if the majority of nixosTests that have no requirement for this technical detail didn't have to explicitly declare it either and would keep using "whatever is the default"; with merely the meaning of the default being changed in the future.

For that we'd need the distinction between "nixos systems in virtual machines" and "nixos systems". What do you think of:

1. Adding an option specifically for declaring VMs; mirroring the `containers` one
2. (Later) Migrating all tests that require VM-level virtualisation to use said option to explicitly declare that fact
3. (Later still) Switching the default implementation for `nodes` to containers once they're production-ready and sufficient time has passed to allow downstream consumers to migrate to the VM option where needed
