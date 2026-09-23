From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 23 Sep 2026 04:50:13 +0000
Message-ID: <563730.rc4079125010@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076355391@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076355391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4079125010
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      # rhine
> +      gpl3Only
> +
> +      # wayland protocols
> +      mit
> +    ];
> +    mainProgram = "rhine";
> +    platforms = lib.platforms.linux;

I think you're probably right, but based on the fact that the river compositor does have a dependency on Linux, and rhine can only run using river, that was what I pulled it from: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ri/river/package.nix#L100

What about doing `pkgs.river.platforms` instead so we can just inherit the upstream settings from the river pkg and then change the platform on that package later if needed?
