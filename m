From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Fri, 13 Sep 2024 20:47:21 +0000
Message-ID: <341215.rc1759500749@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.a3b6bbfec12d@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.a3b6bbfec12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1759500749
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qubes-dom0.nix b/nixos/modules/virtualisation/qubes-dom0.nix
> @@ -0,0 +1,117 @@
> [...]
> +      # FIXME: qubes-core-admin-client system path is hardcoded in qubes-core-admin
> +      pythonPackages.qubes-core-admin-client
> +      # TODO: add option for common tools, those are entirely optional.
> +      pkgs.qubes-manager
> +      pkgs.qubes-core-qubesdb
> +
> +      # Those are not technically optional, but might be disabled for non-gui nixos?
> +      # qvm-appmenus - expected in $PATH by some tools, TODO: patch/wrap packages instead?

I think it makes sense to have all qvm-X commands in PATH by default. Using it will also allow to fix some of dependency cycles.

It would be nice if the system worked without them, but I don't think it is possible without potentially huge QubesOS refactoring.
