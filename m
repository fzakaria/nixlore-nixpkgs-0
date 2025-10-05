From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 05 Oct 2025 05:05:06 +0000
Message-ID: <439978.rc2404279441@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2404279441
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dell-bios-fan-control.nix b/nixos/modules/services/hardware/dell-bios-fan-control.nix
> @@ -0,0 +1,47 @@
> [...]
> +      };
> +    };
> +
> +    # see ref in aur: https://aur.archlinux.org/cgit/aur.git/tree/dell-bios-fan-control-resume.service?h=dell-bios-fan-control-git
> +    systemd.services.dell-bios-fan-control-resume = {
> +      description = "Restart dell-bios-fan-control on resume.";
> +      wants = [ "dell-bios-fan-control.service" ];
> +      wantedBy = [ "suspend.target" ];

I don't think I understand what's going on here. The description claims that `dell-bios-fan-control.service` gets restarted when the system resumes operation. Is the idea that whenever the system suspends, it triggers a sleep and then suspends so that when it wakes up, the service will be restarted? Do you happen to know why the service even needs a restart?

No worries if you're not sure and just copying what you're seeing in AUR, I'm just curious :)
