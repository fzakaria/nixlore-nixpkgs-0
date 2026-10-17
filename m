From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add normaliseNixPaths override
Date: Sat, 17 Oct 2026 15:00:03 +0000
Message-ID: <575237.rc4303140962@nixpkgs.nixlore.dev>
In-Reply-To: <575237.rc4303125546@nixpkgs.nixlore.dev>
References: <575237@nixpkgs.nixlore.dev> <575237.rc4303125546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575237#discussion_r4303140962
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
> @@ -25,6 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-3gECGBSWcGTYQkUlD4X2zrxZVvH2x2xfh5zdZ2jJbDQ=";
>    };
>  
> +  patches = lib.optionals normaliseNixPaths [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/NotAShelf/nyxexprs/refs/heads/main/pkgs/btop/patches/normalize_processes.patch";

Vendoring is preferred in most situations. Although I have seen this style of patching before, it's usually reserved for fetching patches from other distributions.
