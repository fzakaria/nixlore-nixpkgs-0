From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins: move env variable into env for structuredAttrs
Date: Mon, 06 Jul 2026 15:12:58 +0000
Message-ID: <524036.rc3529972817@nixpkgs.nixlore.dev>
In-Reply-To: <524036.patch.2f20355cddfe@nixpkgs.nixlore.dev>
References: <524036@nixpkgs.nixlore.dev> <524036.patch.2f20355cddfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524036#discussion_r3529972817
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>      "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
> +  env.NIX_CFLAGS_COMPILE = [ "-Wno-error" ];

`error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_CFLAGS_COMPILE` attribute is of type list.`
