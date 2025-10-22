From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Wed, 22 Oct 2025 13:41:03 +0000
Message-ID: <454484.rc2452147009@nixpkgs.nixlore.dev>
In-Reply-To: <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev> <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#discussion_r2452147009
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1156,6 +1156,19 @@ in
> [...]
> +        # Do not mount the hosts Nix store inside the VM if a private user namespace is used
> +        # Needed as the resulting overlayfs cannot be mounted inside the container with idmap
> +        # See https://github.com/NixOS/nixpkgs/issues/451167
> +        # See https://github.com/systemd/systemd/issues/25886
> +        virtualisation.vmVariant.virtualisation.useNixStoreImage = builtins.any (
> +          container:
> +          !(builtins.elem container.privateUsers [
> +            null

```suggestion
            0
```
`null` should not be a possible value, `0` is, and equivalent to `identity`.
