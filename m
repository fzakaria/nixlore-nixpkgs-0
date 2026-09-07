From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr: Fix OpenVR compatibility
Date: Mon, 07 Sep 2026 15:46:45 +0000
Message-ID: <560690.rc3951175656@nixpkgs.nixlore.dev>
In-Reply-To: <560690.rc3947358206@nixpkgs.nixlore.dev>
References: <560690@nixpkgs.nixlore.dev> <560690.rc3947358206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560690#discussion_r3951175656
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -78,12 +82,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    libuuid
> +  ];
>  
>    env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
>  
>    postPatch = ''
> -    substituteAllInPlace dash-frontend/src/util/pactl_wrapper.rs \
> +    substituteInPlace dash-frontend/src/util/pactl_wrapper.rs \

I am not fully sure as to why but `substituteAllInPlace` was not working.

stracing wayvr i saw it attempting `execve("/run/wrappers/bin/pactl", ...)` rather than `execve("/nix/store/...-pulseaudio/bin/pactl" ...)`, replacing `substituteAllInPlace` with `substituteInPlace` fixed this though

(I sent you a message on matrix with some screenshots showing the behavior before)
