From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pylibjpeg-libjpeg: unvendor libjpeg source
Date: Mon, 25 Aug 2025 22:50:21 +0000
Message-ID: <434557.rc2299305798@nixpkgs.nixlore.dev>
In-Reply-To: <434557.patch.2aa4e95e49d8@nixpkgs.nixlore.dev>
References: <434557@nixpkgs.nixlore.dev> <434557.patch.2aa4e95e49d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434557#discussion_r2299305798
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjpeg-tools/package.nix b/pkgs/by-name/li/libjpeg-tools/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "A complete implementation of 10918-1 (JPEG) coming from jpeg.org (the ISO group) with extensions for HDR, lossless and alpha channel coding standardized as ISO/IEC 18477 (JPEG XT)";
> +    homepage = "https://github.com/thorfdbg/libjpeg";
> +    license = with lib.licenses; [ gpl3 ];
> +    changelog = "https://github.com/thorfdbg/libjpeg/README.history";
> +    maintainers = with lib.maintainers; [ bcdarwin ];
> +    platforms = lib.platforms.unix;

doesn't build on darwin

https://logs.ofborg.org/?key=nixos/nixpkgs.434557&attempt_id=c993e92d-79a7-4327-b26a-1e24da23dceb
https://gist.github.com/pbsds/a61292b0a2d293982ebb753a54154073

consider using trying gccStdenv or marking it broken.
