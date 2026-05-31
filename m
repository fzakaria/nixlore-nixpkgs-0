From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 14:56:21 +0000
Message-ID: <523847.rc3330395630@nixpkgs.nixlore.dev>
In-Reply-To: <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330395630
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -40,21 +41,22 @@
> [...]
>  let
> -  pname = "warzone2100";
> -
>    sequences = fetchurl {
> -    url = "mirror://sourceforge/warzone2100/warzone2100/Videos/high-quality-en/sequences.wz";
> -    hash = "sha256-kP9VLKSnDiU34CfiLFCY6k7RvBG7f8lBOMbJQac9Kfo=";
> +    url = "https://github.com/Warzone2100/wz-sequences/releases/download/v3/standard-quality-en-sequences.wz";
> +    hash = "sha256-FCrpBb4ojMozNXpJ9CuITBkOgo/AsbF3Pe1d/3dPQaM=";

The src change I understand since fetching it from repos is recommended nowadays iirc. Can't find a source for this though so if you could point me to one i'd be grateful.

However this `sequences` change is just adding 1GB to the cache and to all downloads for no advantage. Tthe official release download location is sourceforge anyway.
