From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fonts: add Noto CJK to default fonts
Date: Tue, 19 May 2026 19:11:40 +0000
Message-ID: <521738.rc3268938828@nixpkgs.nixlore.dev>
In-Reply-To: <521738.patch.27cae711e77c@nixpkgs.nixlore.dev>
References: <521738@nixpkgs.nixlore.dev> <521738.patch.27cae711e77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521738#discussion_r3268938828
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/packages.nix b/nixos/modules/config/fonts/packages.nix
> @@ -46,7 +46,8 @@ in
>          freefont_ttf
>          gyre-fonts # TrueType substitutes for standard PostScript fonts
>          liberation_ttf
> -        unifont

I would nudge against removing Unifont. There might be a few people who use Unifont in their documents (LibreOffice, GIMP, etc.) whose documents will break if it were removed.

The default fontconfig prioritizes Noto CJK, so programs searching for any font with CJK glyphs will find Noto CJK first.
