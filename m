From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:55:35 +0000
Message-ID: <495854.rc2971922116@nixpkgs.nixlore.dev>
In-Reply-To: <495854.rc2971879058@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev> <495854.rc2971879058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#discussion_r2971922116
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -125,20 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            || (echo "${cmakeKey} differs from expected version!"; exit 1)
> -        '';
> -      in
> -      (versionCheck "OBJECTS" objects-version)
> -      + (versionCheck "OPENMSX" openmsx-version)
> -      + (versionCheck "OPENSFX" opensfx-version)
> -      + (versionCheck "TITLE_SEQUENCE" title-sequences-version)
> -    );

How about something like this? Builds just fine.

``` nix
  preConfigure =
    let
      versionCheck = assetKey: url: ''
        grep -qF '"${url}"' assets.json \
          || (echo "${assetKey} differs from expected version!"; exit 1)
      '';
    in
    (versionCheck "objects" objects.url)
    + (versionCheck "openmusic" openmusic.url)
    + (versionCheck "opensfx" opensfx.url)
    + (versionCheck "title-sequences" title-sequences.url);
```
