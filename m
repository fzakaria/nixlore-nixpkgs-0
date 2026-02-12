From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 03:26:17 +0000
Message-ID: <488199.rc2796593424@nixpkgs.nixlore.dev>
In-Reply-To: <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796593424
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -112,6 +109,7 @@ in
>      lib.mkMerge [
>        { nix.settings.pre-build-hook = lib.getExe cfg.package; }
>        (lib.mkIf cfg.presets.nvidia-gpu.enable {
> +        hardware.graphics.enable = lib.mkDefault true;

FWIW, probably could keep the normal priority just as well
