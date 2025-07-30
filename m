From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 15:40:57 +0000
Message-ID: <429473.rc2243119534@nixpkgs.nixlore.dev>
In-Reply-To: <429473.rc2243084784@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev> <429473.rc2243084784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#discussion_r2243119534
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
> @@ -21,6 +22,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # 1. 0001-Drop-support-for-libsoup-older-than-2.42.patch
> +    (fetchpatch2 {
> +      url = "https://salsa.debian.org/debian-gis-team/osm-gps-map/-/raw/debian/1.2.0-4/debian/patches/0001-Drop-support-for-libsoup-older-than-2.42.patch";
> +      hash = "sha256-9KSqXV1ZO21nERlhp0/nZkMuGuMpsr1RfszKkTjyvSo=";
> +    })
> +    # 2. port-to-libsoup3.patch
> +    (fetchpatch2 {
> +      url = "https://salsa.debian.org/debian-gis-team/osm-gps-map/-/raw/debian/1.2.0-4/debian/patches/0001-Port-to-libsoup3.patch";

We were considering tracking their main branch or picking a more recent commit than the release, but then stability would have to be independently checked. We could pull the commit(s) directly, but they can't be applied as a patch on the 1.2.0 release, since the files have changed in the interim. They'd have to be rebased and merged (probably by hand), which is what I assume the Debian people did to construct their patches. Unless I'm misunderstanding what you mean (or missing something).
