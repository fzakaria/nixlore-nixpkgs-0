From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Wed, 24 Dec 2025 08:07:31 +0000
Message-ID: <473683.rc2645084228@nixpkgs.nixlore.dev>
In-Reply-To: <473683.rc2645067147@nixpkgs.nixlore.dev>
References: <473683@nixpkgs.nixlore.dev> <473683.rc2645067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473683#discussion_r2645084228
X-GitHub-Login: Aleksanaa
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

And "disable gdm user" can probably be written as `systemd.user.services.<name>.unitConfig.ConditionUser = [ "!gdm" ]`
