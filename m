From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 04:08:17 +0000
Message-ID: <488199.rc2796672101@nixpkgs.nixlore.dev>
In-Reply-To: <488199.rc2796593424@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.rc2796593424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796672101
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -112,6 +109,7 @@ in
>      lib.mkMerge [
>        { nix.settings.pre-build-hook = lib.getExe cfg.package; }
>        (lib.mkIf cfg.presets.nvidia-gpu.enable {
> +        hardware.graphics.enable = lib.mkDefault true;

Kept `mkDefault` to match `graphical-desktop.nix` and `cage.nix`, which gate `hardware.graphics` the same way for their presets. Can drop to normal priority if you prefer — the practical difference is narrow since anyone enabling nvidia-gpu genuinely needs graphics.
