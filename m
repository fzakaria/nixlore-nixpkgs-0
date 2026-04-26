From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 26 Apr 2026 14:26:57 +0000
Message-ID: <474696.rc3143622555@nixpkgs.nixlore.dev>
In-Reply-To: <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3143622555
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -153,6 +163,15 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
> [...]
> +    wrapProgram $out/bin/shadps4 \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libpulseaudio
> +          pipewire
> +        ]
> +      } \
> +      --prefix PATH : ${lib.makeBinPath [ zenity ]}

The `zenity` is probably necessary due to using the vendored `sdl3`, it should work without this if the one from nixpkgs is used.
