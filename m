From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: fix CVE-2026-90558
Date: Sun, 13 Sep 2026 20:25:31 +0000
Message-ID: <562971.rc4000783755@nixpkgs.nixlore.dev>
In-Reply-To: <562971.patch.49546c7a3212@nixpkgs.nixlore.dev>
References: <562971@nixpkgs.nixlore.dev> <562971.patch.49546c7a3212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562971#discussion_r4000783755
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
> @@ -46,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> +    # TODO: Remove this patch when updating to version 1.8.5
> +    (fetchpatch2 {

Please use `fetchpatch` or add `?full_index=1` to the URL to make sure the FOD hash is stable.

See the warning in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
