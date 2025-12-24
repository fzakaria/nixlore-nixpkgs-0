From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Wed, 24 Dec 2025 22:11:24 +0000
Message-ID: <473683.rc2646307580@nixpkgs.nixlore.dev>
In-Reply-To: <473683.rc2645067147@nixpkgs.nixlore.dev>
References: <473683@nixpkgs.nixlore.dev> <473683.rc2645067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473683#discussion_r2646307580
X-GitHub-Login: gepbird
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

> And "disable gdm user" can probably be written as systemd.user.services.<name>.unitConfig.ConditionUser = [ "!gdm" ]

> Oh `!@system` would be better, this should filter out all system users

These don't seem to work, looking at the [man page](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html?#ConditionUser=), `@system` can be set but it doesn't mention negation.

>Maybe we should disable user service for all system users by default?

I like this idea, but I'm not sure how to implement it. Hopefully no one relies on this, because I imagine debugging a similar issue wouldn't be fun. Maybe only disabling user services for the new gdm-greeter users would be safer.
