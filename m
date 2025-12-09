From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmjit: 0-unstable-2025-02-12 -> 1.18-unstable-2025-11-03 ; blend2d: 0.12 -> 0.21.2-unstable-2025-11-03; pdf4qt: 1.5.1.0 -> 1.5.2.0
Date: Tue, 09 Dec 2025 14:16:06 +0000
Message-ID: <469196.rc2602859370@nixpkgs.nixlore.dev>
In-Reply-To: <469196.patch.c4cbd9ee249b@nixpkgs.nixlore.dev>
References: <469196@nixpkgs.nixlore.dev> <469196.patch.c4cbd9ee249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469196#discussion_r2602859370
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
> @@ -10,24 +11,27 @@
> [...]
>  
>    patches = [
> -    # lcms2 cmake module only appears when built with vcpkg.
> -    # We directly search for the corresponding libraries and
> -    # header files instead.
> -    ./find_lcms2_path.patch
> +    # https://github.com/JakubMelka/PDF4QT/pull/322
> +    (fetchpatch2 {

Please include the patch instead of fetching if it has not been merged
