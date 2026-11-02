From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Mon, 02 Nov 2026 13:46:32 +0000
Message-ID: <579651.rc4443127684@nixpkgs.nixlore.dev>
In-Reply-To: <579651.patch.e43844479dd9@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev> <579651.patch.e43844479dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651#discussion_r4443127684
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -254,7 +254,11 @@ in
>          ''
>        ];
>  
> -      environment.systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
> +      environment = {
> +        systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
> +        # To provide helper binaries (e.g. catatonit) with stable paths.
> +        pathsToLink = [ "/libexec/podman" ];

`/run/current-system/sw/libexec/podman` only exists with `virtualisation.podman.enable`, but `init_path` is set for everyone using `virtualisation.containers`. Someone who installs podman via home-manager or `nix profile` and enables `virtualisation.containers` for `/etc/containers` now gets a path that doesn't exist. `podman run --init` then fails with "container-init binary not found on the host", and pod infra containers fail in `prepareCatatonitMount`. Before this change, podman found catatonit in its own `HELPER_BINARIES_DIR`.

What about setting it here, next to `pathsToLink`?

```nix
virtualisation.containers.containersConf.settings.containers.init_path = lib.mkIf (
  !(config.virtualisation.containers.containersConf.settings ? engine.init_path)
) (lib.mkDefault "/run/current-system/sw/libexec/podman/catatonit");
```

That keeps the path in the same module as the code that creates it, and leaves a user-set `engine.init_path` alone.
