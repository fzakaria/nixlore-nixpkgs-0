From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix dead links
Date: Thu, 29 Oct 2026 06:38:03 +0000
Message-ID: <580232.rc4409397158@nixpkgs.nixlore.dev>
In-Reply-To: <580232.rc4406680036@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev> <580232.rc4406680036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232#discussion_r4409397158
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -374,7 +374,9 @@ in
>                  default = "basic";
>                  description = ''
>                    Dispatcher hook type. Look up the hooks described at
> -                  [https://developer.gnome.org/NetworkManager/stable/NetworkManager.html](https://developer.gnome.org/NetworkManager/stable/NetworkManager.html)
> +                  [
> +                    https://networkmanager.dev/docs/api/latest/

Yes, `NetworkManager-dispatcher(8)` is the right link.
>  Scripts acting on this event **must be** placed or symlinked into the /etc/NetworkManager/dispatcher.d/pre-up.d

The `type` in nixos module is specifically used so that the script ends up in the correct `pre-up.d`/`pre-down.d` directory.
And only these two actions have that requirement, everything else should end up in `/etc/NetworkManager/dispatcher.d` directly (and you can handle more than one action from single script).
