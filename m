From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sun, 02 Nov 2025 02:16:36 +0000
Message-ID: <451922.rc2484100544@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2484100544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
> @@ -0,0 +1,160 @@
> [...]
> +      platforms = lib.platforms.all;
> +    };
> +  });
> +  streamvbyte = stdenv.mkDerivation (finalAttrs: {
> +    pname = "streamvbyte";
> +    version = "efdd9dac"; # see SVB_GITHUB in columnar's cmake/GetStreamvbyte.cmake
> +    src = fetchzip {
> +      url = "https://github.com/manticoresoftware/streamvbyte/archive/efdd9dac.zip";

We must use long hashes as short hashes are not suitable for long term storage.
