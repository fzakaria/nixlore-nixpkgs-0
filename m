From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.lxc: fix lxc test and move to runTestOn
Date: Mon, 10 Nov 2025 01:41:11 +0000
Message-ID: <460219.rc2508499228@nixpkgs.nixlore.dev>
In-Reply-To: <460219.patch.0cd29d61c556@nixpkgs.nixlore.dev>
References: <460219@nixpkgs.nixlore.dev> <460219.patch.0cd29d61c556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460219#discussion_r2508499228
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-instance-common.nix b/nixos/modules/virtualisation/lxc-instance-common.nix
> @@ -27,7 +27,7 @@
>    services.openssh.startWhenNeeded = lib.mkDefault true;
>  
>    # As this is intended as a standalone image, undo some of the minimal profile stuff
> -  documentation.enable = lib.mkDefault true;
> -  documentation.nixos.enable = lib.mkDefault true;
> +  documentation.enable = lib.mkOverride 890 true;
> +  documentation.nixos.enable = lib.mkOverride 890 true;

`containerTarball` was failing on conflicting mkDefault's. Since mkDefault is priority 900, this makes the LXC default take precedence.
