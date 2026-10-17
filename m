From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Sat, 17 Oct 2026 22:06:30 +0000
Message-ID: <454484.rc4304705304@nixpkgs.nixlore.dev>
In-Reply-To: <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev> <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#discussion_r4304705304
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1209,6 +1212,30 @@ in
> [...]
> +        # supports idmap via systemd.
> +        # See https://github.com/NixOS/nixpkgs/issues/451167
> +        virtualisation.vmVariant.virtualisation =
> +          let
> +            privateUserNamespaces = (
> +              builtins.any (
> +                container:
> +                !(builtins.elem container.privateUsers [

optional nit: lib is preferred over builtins
