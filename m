From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 13:36:30 +0000
Message-ID: <570837.c6017465921@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#issuecomment-6017465921
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Just to be clear, are you saying we should bail out of reexec on failure but still allow the rebuild to happen?

This is what I have in mind:

```python
try:
    if flake := Flake.from_arg(args.flake, Remote.from_arg(args.target_host)):
        drv = nix.build_flake(
            NIXOS_REBUILD_ATTR,
            flake,
            grouped_nix_args.flake_build_flags
            | grouped_nix_args.flake_eval_flags
            | {"no_link": True},
        )
    else:
        build_attr = BuildAttr.from_arg(args.attr, args.file)
        drv = nix.build(
            NIXOS_REBUILD_ATTR,
            build_attr,
            grouped_nix_args.build_flags | {"no_out_link": True},
        )
except CalledProcessException as ex:
    logger.warning(
        "could not build a newer version of nixos-rebuild, skipping re-exec",
        exc_info=logger.isEnabledFor(logging.DEBUG),
    )

# Since `drv = None` at this point, we will skip and continuing running with the current `nixos-rebuild-ng` version
```

> Which I believe is from 64 bit values in the filesystem(?) you probably know more than I do.

Very interesting. This seems to be more of an issue with `nix` itself then anything we can handle in `nixos-rebuild-ng`. But I think the workaround is fine anyway.
