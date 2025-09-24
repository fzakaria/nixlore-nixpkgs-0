From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Wed, 24 Sep 2025 21:44:54 +0000
Message-ID: <444428.rc2377146977@nixpkgs.nixlore.dev>
In-Reply-To: <444428.rc2374876474@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev> <444428.rc2374876474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#discussion_r2377146977
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -239,6 +245,10 @@ in
>          system.fsPackages = [ cfg.package ];
>          services.udev.packages = [ cfg.package ];
>  
> +        boot.extraModulePackages = lib.optionals (!config.boot.kernelPackages.bcachefs.meta.broken) [
> +          config.boot.kernelPackages.bcachefs
> +        ];

@vladexa, @boomshroom, please **do not** make any style suggestions that are not either (a) in line with a documented policy (though feel free to work on introducing policies if you feel strongly about particular style decisions!) or (b) improve _egregiously_ unreadable code in really weird specific cases.

See also https://discourse.nixos.org/t/lib-optional-considered-harmful/7081

These reviews waste established contributors' time, discourage newbies by showing them that there are "rules" that they have to follow but can't just read up on, and worsen everyone's experience by drowning out valuable commentary.
