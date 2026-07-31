From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-monitor: enable GPU monitoring
Date: Fri, 31 Jul 2026 22:20:42 +0000
Message-ID: <547684.rc3693689250@nixpkgs.nixlore.dev>
In-Reply-To: <547684.patch.d0995d75555e@nixpkgs.nixlore.dev>
References: <547684@nixpkgs.nixlore.dev> <547684.patch.d0995d75555e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547684#discussion_r3693689250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
> @@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      just
>      libcosmicAppHook
>      rustPlatform.bindgenHook
> +    autoAddDriverRunpath # for GPU monitoring

@NixOS/cuda-maintainers 
Earlier this week, we decided to gate this behind `cudaSupport`.
However, in this case, it's very unlikely that the average cosmic user will realize that he needs to enable `cudaSupport` for the system monitor to detect his GPU. WDYT?
