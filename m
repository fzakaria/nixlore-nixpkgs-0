From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Thu, 25 Dec 2025 10:51:42 +0000
Message-ID: <473683.rc2646859453@nixpkgs.nixlore.dev>
In-Reply-To: <473683.rc2645067147@nixpkgs.nixlore.dev>
References: <473683@nixpkgs.nixlore.dev> <473683.rc2645067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473683#discussion_r2646859453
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

> > These don't seem to work, looking at the [man page](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html?#ConditionUser=), `@system` can be set but it doesn't mention negation.
> 
> It's weird that there are indeed a lot of `!@system` usage in-tree: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20!%40system&type=code

That's interesting. I also tried `systemd.user.services.opentabletdriver.unitConfig.ConditionUser = "!@system";`, so without using a list `[ "!@system" ]`, but it has the same result which doesn't fix the issue.

(I'm wondering if those examples actually work or if it was just copy-pasted a bunch of times, or stopped working at some point.)
