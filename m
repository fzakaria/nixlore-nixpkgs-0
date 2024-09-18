From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 18 Sep 2024 08:41:49 +0000
Message-ID: <341215.rc1764642182@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1759500749@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1759500749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1764642182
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

There is currently no dependency cycles, but some parts of the stack assume qvm-* commands are in PATH.
I don't think it is worth rewrapping everything, Its fine as long as there is no dependencies with hardcoded /run/current-system paths
