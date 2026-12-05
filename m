From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsnes-hd: fix blank video on darwin
Date: Sat, 05 Dec 2026 13:15:14 +0000
Message-ID: <596068.rc4811143628@nixpkgs.nixlore.dev>
In-Reply-To: <596068.patch.8835a4a872e5@nixpkgs.nixlore.dev>
References: <596068@nixpkgs.nixlore.dev> <596068.patch.8835a4a872e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596068#discussion_r4811143628
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
> @@ -43,6 +43,12 @@ stdenv.mkDerivation {
> [...]
>      # directory in the current nix profile.
>      ./patches/0001-macos-copy-app-to-prefix.patch
> +
> +    # hiro's Cocoa label and viewport fill their dirty rect, which on macOS 14+
> +    # can be the whole window, painting over the video. Fill only their own
> +    # bounds, as in
> +    # https://github.com/ares-emulator/ares/commit/693447d0e038188035d81e3d0d54c404e494efb1
> +    ./patches/0002-macos-hiro-draw-in-bounds.patch

It would be good if you can submit the patch upstream too
