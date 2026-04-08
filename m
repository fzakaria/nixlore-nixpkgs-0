From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 12:23:08 +0000
Message-ID: <507676.rc3051272885@nixpkgs.nixlore.dev>
In-Reply-To: <507676.patch.467d06d8b027@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.patch.467d06d8b027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051272885
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -151,7 +151,7 @@ in
>      # We can't just rely on 'Conflicts=autovt@tty1.service' because
>      # 'switch-to-configuration switch' will start 'autovt@tty1.service'
>      # and kill the display manager.
> -    systemd.targets.getty.wants = lib.mkIf (!config.services.displayManager.enable) [
> +    systemd.targets.getty.wants = lib.mkIf (!(config.services.displayManager.enable or false)) [

and this to modules/services/display-managers/default.nix.
