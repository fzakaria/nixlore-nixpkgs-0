From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry_mac: 1.1.1.1 -> 1.3.1.1
Date: Wed, 29 Jul 2026 08:54:36 +0000
Message-ID: <529678.rc3672547802@nixpkgs.nixlore.dev>
In-Reply-To: <529678.patch.dada0f0df541@nixpkgs.nixlore.dev>
References: <529678@nixpkgs.nixlore.dev> <529678.patch.dada0f0df541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529678#discussion_r3672547802
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -37,6 +37,9 @@ stdenv.mkDerivation rec {
>      chmod -R u+w macosx/*.nib
>      # pinentry_mac requires updated macros to correctly detect v2 API support in libassuan 3.x.
>      cp '${lib.getDev libassuan}/share/aclocal/libassuan.m4' m4/libassuan.m4
> +    # Likewise, the bundled gpg-error.m4 is too old to detect libgpg-error via gpgrt-config
> +    # (the gpg-error-config it falls back to is now a deprecated stub), so use the updated macro.
> +    cp '${lib.getDev libgpg-error}/share/aclocal/gpg-error.m4' m4/gpg-error.m4

Instead of copying m4 macros by hand, could we declare the deps as buildInputs?
```
buildInputs = [
  libassuan
  libgpg-error
];
```

Tested this on aarch64-darwin:
```
checking for GPG Error - version >= 1.16... yes (1.61)
checking for LIBASSUAN - version >= 2.1.0... yes (3.0.2)
```
