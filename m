From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-lv2: use src from web.archive, remove mainProgram
Date: Tue, 16 Dec 2025 11:39:34 +0000
Message-ID: <471260.rc2622925597@nixpkgs.nixlore.dev>
In-Reply-To: <471260.rc2622698727@nixpkgs.nixlore.dev>
References: <471260@nixpkgs.nixlore.dev> <471260.rc2622698727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471260#discussion_r2622925597
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
> @@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2;
>      maintainers = [ lib.maintainers.magnetophon ];
>      platforms = lib.platforms.linux;
> -    mainProgram = "convert4chan";

Yes, this was intentional.
This package is an audio-effect, a .so file that you run inside another program.
This ``convert4chan`` is a supporting program that most users will never use, or will use once or twice.
The mainProgram line was added as part of a treewide effort by @h7x4, but in this case it does not apply.
