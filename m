From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 12:37:42 +0000
Message-ID: <507676.rc3051349742@nixpkgs.nixlore.dev>
In-Reply-To: <507676.patch.f8c5177241ab@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.patch.f8c5177241ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051349742
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -869,7 +869,7 @@ in
>      # permission to run the command. This next part is only enabled if polkit is enabled because the
>      # error that we’re trying to avoid can’t possibly happen if polkit isn’t enabled. When polkit isn’t
>      # enabled, run0 will fail before it even tries to run the command.
> -    security.pam.services = mkIf config.security.polkit.enable {
> +    security.pam.services = mkIf (config.security.polkit.enable or false) {

This should probably be moved to polkit, as it's optional while systemd is not.
