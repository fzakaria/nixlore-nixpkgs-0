From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 15:25:42 +0000
Message-ID: <439978.rc2532026753@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2404279441@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2404279441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532026753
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

I suppose this is the answer: https://aur.archlinux.org/packages/dell-bios-fan-control-git#comment-939247

It would be kinda nice to find out what causes the state to reset and make a more dependable target, but I guess that is out of scope of this PR. Maybe you could leave a comment pointing to this discussion though, so anyone reading the code wouldn't have to dig it up?
