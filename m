From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 16 Nov 2025 13:30:05 +0000
Message-ID: <428369.rc2531958981@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2525298304@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2525298304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2531958981
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -69,6 +106,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DDOWNLOAD_CAPSTONE=off"
>      "-DTRACY_STATIC=off"
> +    "-DCPM_SOURCE_CACHE=/build/source/cpm_source_cache"

I'm not sure that `${finalAttrs.src.name}` would work, because that would just resolve to `source/` instead of `/build/source`... and i don't think the cwd is the `/build` directory right?
