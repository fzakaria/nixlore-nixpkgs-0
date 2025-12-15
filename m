From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-image-reaction: init at 1.3
Date: Mon, 15 Dec 2025 16:51:03 +0000
Message-ID: <471024.rc2620147476@nixpkgs.nixlore.dev>
In-Reply-To: <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
References: <471024@nixpkgs.nixlore.dev> <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471024#discussion_r2620147476
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DLibObs_DIR=${obs-studio.src}/libobs"
> +    "-DOBS_INCLUDE_DIR=${obs-studio}/include/obs"
> +    "-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"
> +    "-DOBS_FRONTEND_API_INCLUDE_DIR=${obs-studio.src}/frontend/api"
> +  ];

You can use `lib.cmakeFeature`, it's more idiomatic.
