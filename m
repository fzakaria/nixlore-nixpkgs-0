From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Tue, 17 Feb 2026 15:26:33 +0000
Message-ID: <490123.rc2817639028@nixpkgs.nixlore.dev>
In-Reply-To: <490123.patch.ab9ad415916a@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev> <490123.patch.ab9ad415916a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#discussion_r2817639028
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -283,7 +282,28 @@ stdenv.mkDerivation (finalAttrs: {
>                from = "kernel";
>                to = "kernel-open";
>              }) patches)
> -            ++ patchesOpen;
> +            ++ patchesOpen
> +            ++
> +              lib.optionals

Why is it not in default.nix along with the other patches ? If this is based on cachyos patches, why is it using vendored patches instead of fetchPatch ?
