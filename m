From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xf86-video-{amdgpu,dummy,fbdev,intel,nv,omap}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Sat, 10 Jan 2026 11:50:01 +0000
Message-ID: <478705.rc2678592344@nixpkgs.nixlore.dev>
In-Reply-To: <478705.rc2678584856@nixpkgs.nixlore.dev>
References: <478705@nixpkgs.nixlore.dev> <478705.rc2678584856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478705#discussion_r2678592344
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xf86-video-intel/package.nix b/pkgs/by-name/xf/xf86-video-intel/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    "--enable-tools"
> +  ];
> +
> +  patches = [ ./use_crocus_and_iris.patch ];
> +
> +  # passthru = {
> +  #   updateScript = nix-update-script { extraArgs = [ "--version-regex=xf86-video-intel-(.*)" ]; };
> +  # };

because xf86-video-intel hasn't had a release in ages and we use some unreleased git rev
do you know of a way to make nix-update look for new git commits instead of tags or releases?
