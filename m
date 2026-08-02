From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 02 Aug 2026 15:36:49 +0000
Message-ID: <495515.rc3699543914@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc3698968887@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc3698968887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r3699543914
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -1,17 +1,28 @@
> [...]
>    installShellFiles,
> -  coreutils,
> -  nix-update-script,
>    nixosTests,
> -}:
> +  stdenvNoCC,
>  
> +  withStaticCronet ? true,

This will break darwin builds: only linux support `withStaticCronet = false`.
