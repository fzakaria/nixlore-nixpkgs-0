From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 17:10:33 +0000
Message-ID: <341215.rc1755189474@nixpkgs.nixlore.dev>
In-Reply-To: <341215.r2297916834@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.r2297916834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755189474
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qubes.nix b/nixos/modules/virtualisation/qubes.nix
> @@ -0,0 +1,34 @@
> +{lib, pkgs, config, ...}:
> +let
> +  inherit (lib) mkEnableOption mkIf;
> +  cfg = config.virtualisation.qubes;
> +in {
> +  # FIXME: Should it be qubes-dom0 or smth?

Let's mirror the Xen module. dom0 stuff is at the top-level (`virtualisation.qubes.*`) and domU stuff is under `virtualisation.qubes.guest.*`.

The file itself should be `qubes-dom0.nix` though.
