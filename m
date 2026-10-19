From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix build
Date: Mon, 19 Oct 2026 18:48:35 +0000
Message-ID: <575619.rc4317553513@nixpkgs.nixlore.dev>
In-Reply-To: <575619.rc4317079502@nixpkgs.nixlore.dev>
References: <575619@nixpkgs.nixlore.dev> <575619.rc4317079502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575619#discussion_r4317553513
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

From OpenCode, DeepSeek-v4-Flash:

Bisect:

Targeted bisect points at the patchelf 0.15.2 → 0.19.2 bump, dcd39b08ff0d (2026-10-01).
Tested the same 4.7.2 template (and 4.4.1) with each patchelf:
patchelf	set-interpreter + set-rpath	result

- 0.12	✓	runs
- 0.15.2	✓	runs
- 0.18.0-unstable	✓	dl_main segfault
- 0.19.2	✓	dl_main segfault

- export-bin-runs has existed since March 2025, when nixpkgs shipped patchelf 0.15.0/0.15.2 — so it would have passed then.
- The default patchelf stayed at 0.15.2 until dcd39b08ff0d jumped it to 0.19.2; your PR base (2026-10-18) includes that commit.
- Upstream patchelf reports the regression starting at 0.17.0 (NixOS/patchelf#446 (https://github.com/NixOS/patchelf/issues/446)).
