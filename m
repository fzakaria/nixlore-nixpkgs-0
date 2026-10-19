From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix build
Date: Mon, 19 Oct 2026 19:08:12 +0000
Message-ID: <575619.rc4317740016@nixpkgs.nixlore.dev>
In-Reply-To: <575619.rc4317079502@nixpkgs.nixlore.dev>
References: <575619@nixpkgs.nixlore.dev> <575619.rc4317079502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575619#discussion_r4317740016
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -321,27 +335,29 @@ let
> [...]
> -                        libxrandr
> -                        vulkan-loader
> -                      ]
> -                      ++ lib.optionals stdenv.hostPlatform.isLinux [
> -                        alsa-lib
> -                        udev
> -                      ];
> +                    # autoPatchelfHook adds a long RPATH, which makes patchelf

~~Keep workaround until `patchelf` is patched?~~

I'll drop the workaround.
