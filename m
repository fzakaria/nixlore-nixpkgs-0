From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nspawn-container: add virtualisation.credentials support
Date: Thu, 25 Jun 2026 12:58:28 +0000
Message-ID: <535258.rc3474540255@nixpkgs.nixlore.dev>
In-Reply-To: <535258.patch.b4a5a3d28f06@nixpkgs.nixlore.dev>
References: <535258@nixpkgs.nixlore.dev> <535258.patch.b4a5a3d28f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535258#discussion_r3474540255
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/credentials-options.nix b/nixos/modules/virtualisation/credentials-options.nix
> @@ -0,0 +1,63 @@
> [...]
> +          options,
> +          config,
> +          ...
> +        }:
> +        {
> +          options = {
> +            source = lib.mkOption {
> +              type = lib.types.nullOr (lib.types.pathWith { });

We might want to assert that the  `source` can only be a relative path if the container/VM is called from the test driver. Otherwise (when building VMs and running them locally) behaviour would differ depending on PWD.

This behaviour was already present with QEMU VMs only. Just an idea which we might want to address in a follow-up.
