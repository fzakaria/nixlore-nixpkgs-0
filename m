From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Fri, 07 Nov 2025 18:19:18 +0000
Message-ID: <439978.rc2504896428@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2404279441@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2404279441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2504896428
X-GitHub-Login: rickyelopez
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

So I'll start by saying I'm not 100% sure. I am largely just copying exactly the services from the AUR. I _think_ the answer is that the service has to be restarted on wake from suspend, and that for some reason if it is restarted _too soon_ after wake, it doesn't work. I believe the 30s sleep is supposed to start upon resuming from sleep/suspend, but I'm not sure that that's actually what is happening here.
