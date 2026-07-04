From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Sat, 04 Jul 2026 07:49:41 +0000
Message-ID: <537169.rc3522799423@nixpkgs.nixlore.dev>
In-Reply-To: <537169.rc3521454229@nixpkgs.nixlore.dev>
References: <537169@nixpkgs.nixlore.dev> <537169.rc3521454229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169#discussion_r3522799423
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -4,30 +4,41 @@
> [...]
>      owner = "vuejs";
>      repo = "language-tools";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-q/5erEPVtXdpsyGnxuq+QySsZKibvKLvniDI1glIP0s=";
> +    hash = "sha256-uiYhVVRiHyq+0S8czBY082vsqtCPqj29K9DjH0f+8u4=";
>    };
>  
> +  patches = [ ./add-pkg-pr-new-integrities.patch ];

We could fetchpatch that commit instead of vendoring our own patch, but looking at upstream's release cycle they should make a new release in weeks where we can drop this patch, so it doesn't really matter. Plus I don't want to lengthen this by another review cycle when it is broken on stable and actively annoys users.
