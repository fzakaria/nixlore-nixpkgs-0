From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Sun, 28 Sep 2025 19:09:04 +0000
Message-ID: <435428.rc2386278283@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383574981@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383574981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2386278283
X-GitHub-Login: nikstur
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

I'm sure we can fix all of them. The idea here is to start somewhere (i.e. with a pretty restricted system) and then improve iteratively from there. This has worked well with the Perlless profile where the community jumped in on things they care about.

`shutdownRamfs` is something I personally want/need to get bashless. However, I don't want to include it in the scope of this PR so that we can get this PR over the finish line.
