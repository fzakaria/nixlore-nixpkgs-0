From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Sun, 11 Jan 2026 18:34:13 +0000
Message-ID: <473683.rc2680047433@nixpkgs.nixlore.dev>
In-Reply-To: <473683.rc2645067147@nixpkgs.nixlore.dev>
References: <473683@nixpkgs.nixlore.dev> <473683.rc2645067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473683#discussion_r2680047433
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
> @@ -60,6 +63,12 @@ in
>  
>        serviceConfig = {
>          Type = "simple";
> +        # workaround for https://github.com/NixOS/nixpkgs/issues/469340
> +        ExecStartPre = pkgs.writeShellScript "disable-for-gdm-greeter" ''
> +          if [[ "$USER" = "gdm-greeter" ]]; then

If the `!@system` thing is not working for us specifically there's definitely _something_ going on... Alas I am neither that experienced with SysD to know how to even approach the problem myself. :sweat_smile:

Maybe folks over the systemd nixos's room could know something about this.

> Otherwise I'd like to go forward with this slightly hacky solution that stops the service for gdm-greeter, as this is unusable for GNOME users without digging through GitHub issues.

Definitely agree. Having a working GNOME is worth some temporal hackyness.
