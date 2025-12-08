From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 10:34:01 +0000
Message-ID: <468921.rc2598035879@nixpkgs.nixlore.dev>
In-Reply-To: <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2598035879
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
> -    libgcrypt
> -    gnutls
> +    # We don't need GnuTLS despite the configure warning about its absence,
> +    # because ntfsdecrypt from ntfs-3g is not used in ntfsprogs-plus and is not built.
> +    # See: https://github.com/search?q=repo%3Antfsprogs-plus%2Fntfsprogs-plus%20gnutls&type=code
> +    # gnutls
>    ]

```suggestion
# We don't need GnuTLS despite the configure warning about its absence,
# because ntfsdecrypt from ntfs-3g is not used in ntfsprogs-plus and is not built.
# See: https://github.com/search?q=repo%3Antfsprogs-plus%2Fntfsprogs-plus%20gnutls&type=code
buildInputs = 
```
