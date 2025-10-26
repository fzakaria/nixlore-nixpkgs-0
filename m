From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotton: drop
Date: Sun, 26 Oct 2025 15:25:00 +0000
Message-ID: <455326.rc2463877260@nixpkgs.nixlore.dev>
In-Reply-To: <455326.patch.5a3bf2b1a4a5@nixpkgs.nixlore.dev>
References: <455326@nixpkgs.nixlore.dev> <455326.patch.5a3bf2b1a4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455326#discussion_r2463877260
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cotton/package.nix b/pkgs/by-name/co/cotton/package.nix
> @@ -1,21 +1,30 @@
> [...]
> +    hash = "sha256-GF5RtQmzPCDp5H1EW5rl+GDr2/xKA9zrjOeYyCdBtmI=";
>    };
>  
> -  cargoHash = "sha256-y162tjxPGZQiYBJxFk4QN9ZqSH8jrqa5Y961Sx2zrRs=";
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      name = "Fix-CVE-2025-62518";
> +      url = "https://github.com/danielhuang/cotton/commit/586fb861e9cef540dd3973210d82923436b8bc4b.patch?full_index=1";

Upstream PR was closed and PR branch deleted, so this URL might disappear soon (making this review blocking until the patch has been vendored or cotton is dropped)
