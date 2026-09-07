From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr: Fix OpenVR compatibility
Date: Mon, 07 Sep 2026 07:13:29 +0000
Message-ID: <560690.rc3947358206@nixpkgs.nixlore.dev>
In-Reply-To: <560690.patch.99d9a4d6cd0a@nixpkgs.nixlore.dev>
References: <560690@nixpkgs.nixlore.dev> <560690.patch.99d9a4d6cd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560690#discussion_r3947358206
X-GitHub-Login: Scrumplex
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

If you take a look at the source code, there are many `std::process::Command::new` invocations in that file using `"pactl"`. That's why it should be `substituteAllInPlace`
