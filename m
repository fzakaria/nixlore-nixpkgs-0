From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Prefix udev rules with number < 72
Date: Mon, 27 Jul 2026 15:26:06 +0000
Message-ID: <546335.rc3658558097@nixpkgs.nixlore.dev>
In-Reply-To: <546335.patch.1edff5e3ecf1@nixpkgs.nixlore.dev>
References: <546335@nixpkgs.nixlore.dev> <546335.patch.1edff5e3ecf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546335#discussion_r3658558097
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -133,14 +133,19 @@ in
> [...]
> -          SUBSYSTEM=="misc", KERNEL=="vboxguest", TAG+="systemd"
> -        '';
> +        services.udev.packages = lib.singleton (
> +          pkgs.writeTextFile {
> +            name = "virtualboxGuestAdditions";
> +            text = ''
> +              # /dev/vboxuser is necessary for VBoxClient to work
> +              KERNEL=="vboxuser",  OWNER="root", GROUP="vboxuserdev", MODE="0660", TAG+="uaccess"

Just a nitpick, but when we are touching those rules, we could also fix this whitespace:
```suggestion
              KERNEL=="vboxuser", OWNER="root", GROUP="vboxuserdev", MODE="0660", TAG+="uaccess"
```
