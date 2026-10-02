From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elio-bin: init at 1.11.2
Date: Fri, 02 Oct 2026 08:23:00 +0000
Message-ID: <549527.c5948107562@nixpkgs.nixlore.dev>
In-Reply-To: <549527@nixpkgs.nixlore.dev>
References: <549527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549527#issuecomment-5948107562
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging this!

I have one small suggestion: elio makes use of a number of [optional tools](https://elio-fm.github.io/docs/optional-tools/):

- `_7zz`: for archive previews and extraction support for more formats.
- `ffmpeg-headless` (or `ffmpeg`, though the former is leaner and suffices): for audio and video metadata, video thumbnails and preview support for more image formats.
- `poppler-utils`: for PDF metadata and rendered previews.
- `resvg`: for SVG previews.
- `zoxide`: for `z` jumping.

It might be a good idea to wrap the following ones onto elio's PATH by default, [like Yazi does with its `optionalDeps` argument](https://github.com/NixOS/nixpkgs/blob/4e943fbcb4b3ebdf717d552458794b9d52c40700/pkgs/by-name/ya/yazi/package.nix#L8-L20):

```nix
{
  optionalDeps ? [
    _7zz
    ffmpeg-headless
    poppler-utils
    resvg
    zoxide
  ]
}
```
There are also some alternatives/fallbacks:

- __For `_7zz`__:
  - `_7zz-rar` (unfree): `_7zz` with added RAR extraction support.
  - `cdrkit`: for listing ISO images.
  - `libarchive`: support for ISO images and rare archive formats.
  - `unrar` (unfree): for RAR and CBR when `_7zz` is used instead of `_7zz-rar`.
- __For `resvg`__:
  - `imagemagick`: alternative for SVG previews.

[Mirroring Yazi again](https://github.com/NixOS/nixpkgs/blob/4e943fbcb4b3ebdf717d552458794b9d52c40700/pkgs/by-name/ya/yazi/package.nix#L7), an `extraPackages ? [ ]` could be added to allow for the fallbacks to be specified by users via `elio-bin.override { extraPackages = [ ... ]; }`. And users who want to use `_7zz-rar` would swap it in for `_7zz` in `optionalDeps`.

Side note: elio released ~~[1.12.0](https://github.com/elio-fm/elio/releases/tag/v1.12.0)~~ [1.13.0](https://github.com/elio-fm/elio/releases/tag/v1.13.0)[^1] a while ago, so this should probably get bumped accordingly (though I assume the maintainers would ask for this anyway, just mentioning it for visibility).

[^1]: There will likely be a newer version by the time this gets merged; I won't keep updating this comment. :sweat_smile:
