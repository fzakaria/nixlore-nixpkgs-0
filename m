From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-monitor: enable GPU monitoring
Date: Fri, 31 Jul 2026 23:58:44 +0000
Message-ID: <547684.rc3694003776@nixpkgs.nixlore.dev>
In-Reply-To: <547684.rc3693689250@nixpkgs.nixlore.dev>
References: <547684@nixpkgs.nixlore.dev> <547684.rc3693689250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547684#discussion_r3694003776
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
> @@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      just
>      libcosmicAppHook
>      rustPlatform.bindgenHook
> +    autoAddDriverRunpath # for GPU monitoring

That was also my conclusion when investigation how to solve this. 
Most packages with `cudaSupport` also add some nvidia specific package, which is not required here. 

So while this is only required for nvidia GPUs (I assume?), the solution itself is more of a "this application reads GPU stats, so we should add the driver."
