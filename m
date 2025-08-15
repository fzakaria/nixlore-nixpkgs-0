From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrfutil: fix dynamically linked executable issue and drop darwin support
Date: Fri, 15 Aug 2025 10:43:58 +0000
Message-ID: <433952.rc2278779161@nixpkgs.nixlore.dev>
In-Reply-To: <433952.patch.b49a50ccc92c@nixpkgs.nixlore.dev>
References: <433952@nixpkgs.nixlore.dev> <433952.patch.b49a50ccc92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433952#discussion_r2278779161
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
> @@ -52,8 +66,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      homepage = "https://www.nordicsemi.com/Products/Development-tools/nRF-Util";
>      changelog = "https://docs.nordicsemi.com/bundle/nrfutil/page/guides/revision_history.html";
>      license = licenses.unfree;
> -    platforms = attrNames supported;
> -    maintainers = with maintainers; [ h7x4 ];
> +    platforms = platforms.linux;

i wouldn't change this, since now it implies that the binary would work on `aarch64-linx` which there is no source for.
