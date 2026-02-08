From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Sun, 08 Feb 2026 21:34:53 +0000
Message-ID: <488429.rc2779899142@nixpkgs.nixlore.dev>
In-Reply-To: <488429.rc2779814413@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.rc2779814413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2779899142
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -81,14 +90,25 @@ in
> [...]
>      };
>  
> +    systemd.services.post-boot = {
> +      description = "Post-boot Actions";
> +      # It's not well defined at what point in the bootup sequence this should run
> +      # we should eventually just remove this.
> +      after = [ "basic.target" ];
> +      wantedBy = [ "basic.target" ];

If it's supposed to run asap after systemd started, it should be run before sysinit.target. basic.target is weirdly placed in the middle of the boot process. But I'd vote for multi-user.target.
