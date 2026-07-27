From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-workhorse: migrate to by-name
Date: Mon, 27 Jul 2026 08:54:58 +0000
Message-ID: <530062.rc3655692008@nixpkgs.nixlore.dev>
In-Reply-To: <530062.patch.be001b20efb3@nixpkgs.nixlore.dev>
References: <530062@nixpkgs.nixlore.dev> <530062.patch.be001b20efb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530062#discussion_r3655692008
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-workhorse/package.nix b/pkgs/by-name/gi/gitlab-workhorse/package.nix
> @@ -1,32 +1,28 @@
> [...]
>    sourceRoot = "${finalAttrs.src.name}/workhorse";
>  
> -  vendorHash = "sha256-X1+neA2g61BR1VRKXzeqNath0+SYXRbU4vzEg1KD2sY=";
> +  vendorHash = "sha256-6/50YxOW3NK5qzy0ALERCMK3JpLJflnw8ePAvNXANxQ=";
>    buildInputs = [ git ];
>    ldflags = [ "-X main.Version=${finalAttrs.version}" ];
>    doCheck = false;
> -  prodyVendor = true;

If `proxyVendor` was never used, we should rather drop it instead.
