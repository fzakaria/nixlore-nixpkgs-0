From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove runc from the default extraRuntimes list
Date: Mon, 12 Oct 2026 05:54:40 +0000
Message-ID: <506856.rc4245035363@nixpkgs.nixlore.dev>
In-Reply-To: <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev> <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856#discussion_r4245035363
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -32,12 +32,6 @@ import ../make-test-python.nix (
> [...]
>            networking.hostId = "00000000";
>          };
> -      rootful_norunc =
> -        { pkgs, ... }:
> -        {
> -          virtualisation.podman.enable = true;
> -          virtualisation.podman.extraRuntimes = [ ];
> -        };

With this node and the runc subtests gone, `extraRuntimes` has no test coverage anymore. What about flipping the node instead of dropping it?

```nix
      rootful_runc =
        { pkgs, ... }:
        {
          virtualisation.podman.enable = true;
          virtualisation.podman.extraRuntimes = [ pkgs.runc ];
        };
```

plus `rootful_runc.wait_for_unit("sockets.target")` and the "Run container as root with runc" subtest running against `rootful_runc`.

As a side effect this keeps the runc variant of podman built by Hydra, similar to the zfs hack on the `rootful` node, so users opting back into runc still get a cache hit.
