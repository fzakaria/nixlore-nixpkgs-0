From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Fri, 26 Sep 2025 21:59:22 +0000
Message-ID: <435428.rc2383574981@nixpkgs.nixlore.dev>
In-Reply-To: <435428.patch.0e0be1398ad9@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.patch.0e0be1398ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2383574981
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # the wrapper script is in bash
> +  security.enableWrappers = lib.mkDefault false;
> +  # kexec script is written in bash
> +  boot.kexec.enable = lib.mkDefault false;
> +  # Relies on bash scripts
> +  powerManagement.enable = lib.mkDefault false;
> +  # Has some bash inside
> +  systemd.shutdownRamfs.enable = lib.mkDefault false;

Any chance we could fix this one? The `shutdownRamfs` can be pretty important.
