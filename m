From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 16:17:52 +0000
Message-ID: <456709.rc2474134407@nixpkgs.nixlore.dev>
In-Reply-To: <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev> <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709#discussion_r2474134407
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libinput
> +    libxkbcommon
> +    wayland
> +  ];
> +
> +  # Skip the pkg-config check in the Makefile since we know it's available
> +  preBuild = ''
> +    # The Makefile uses 'which' to check for pkg-config, but we don't need this check

alternatively you could add `which` to `nativeBuildInputs` (not a request, both ways work equally fine)
