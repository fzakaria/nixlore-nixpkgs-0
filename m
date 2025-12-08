From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 09:53:06 +0000
Message-ID: <468921.rc2597883428@nixpkgs.nixlore.dev>
In-Reply-To: <468921.rc2597878775@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.rc2597878775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2597883428
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -34,8 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gnutls
> +
> +    # We don't need GnuTLS despite the configure warning about its absence,
> +    # because ntfsdecrypt from ntfs-3g is not used in ntfsprogs-plus and is not built.
> +    # See: https://github.com/search?q=repo%3Antfsprogs-plus%2Fntfsprogs-plus%20gnutls&type=code
> +    # gnutls
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ libuuid ]

On linux, libuuid is an alias of util-linux-minimal.
https://github.com/NixOS/nixpkgs/blob/fa225cda98194aa07781c087e171d8e7e7757053/pkgs/top-level/all-packages.nix#L9783
