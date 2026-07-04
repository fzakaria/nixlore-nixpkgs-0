From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sat, 04 Jul 2026 02:28:01 +0000
Message-ID: <482695.rc3522417226@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r3522417226
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.programs.pinnacle;
> +  inherit (lib.options) mkEnableOption mkPackageOption;
> +in
> +{
> +  options.programs.pinnacle = {

issue (blocking): register the NixOS module

This file is not added to `nixos/modules/module-list.nix`, so configs cannot set `programs.pinnacle`. Right now attempting to use will fail with `The option programs.pinnacle does not exist`.
