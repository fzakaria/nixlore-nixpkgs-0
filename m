From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentabletdriver: fix "Daemon is already running"
Date: Sat, 10 Jan 2026 19:03:38 +0000
Message-ID: <473683.rc2678904837@nixpkgs.nixlore.dev>
In-Reply-To: <473683.rc2645067147@nixpkgs.nixlore.dev>
References: <473683@nixpkgs.nixlore.dev> <473683.rc2645067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473683#discussion_r2678904837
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

> (I'm wondering if those examples actually work or if it was just copy-pasted a bunch of times, or stopped working at some point.)

Uh, it seams that, at least in _2018_, it was something that existed, found it mentioned in [some SysD issue](https://github.com/systemd/systemd/issues/10184#:~:text=A%20timer%20with-,%22ConditionUser%3D!%40System%22,-in%20its%20timer).

> It's weird that there are indeed a lot of `!@system` usage in-tree: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20!%40system&type=code

Yep, and not only constrained to `nixpkgs`, a quick global search in GitHub surfaces tons of occurrences. :thinking: 

---
Edit: because I think I accidentally pinged someone. :skull:
