From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: Fix flags
Date: Sun, 31 Aug 2025 10:40:00 +0000
Message-ID: <438688.rc2312397944@nixpkgs.nixlore.dev>
In-Reply-To: <438688.patch.730705214582@nixpkgs.nixlore.dev>
References: <438688@nixpkgs.nixlore.dev> <438688.patch.730705214582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438688#discussion_r2312397944
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -26,12 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-Wno-error=discarded-qualifiers" # for Linux 4.19 compatibility
>      "-Wno-error=sign-compare"
>    ];
>  
> +  postBuild = ''
> +    # Don't use makeFlags for userspace stuff
> +    make library pyevdi
> +  '';

I wonder if this would make sense to be in a separate package, like with ZFS…
