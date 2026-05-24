From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 21:23:17 +0000
Message-ID: <522847.rc3295322978@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293946886@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293946886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295322978
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -799,6 +800,10 @@ stdenvNoCC.mkDerivation {
>      + optionalString (!nativeTools && !isArocc) ''
>        ccLDFlags=()
>        ccCFlags=()
> +    ''
> +    # Injecting CFlags and LDFlags causes duplicate rpath at linking
> +    # stage for Alire GNAT. Skip adding flags here.
> +    + optionalString (!nativeTools && !isArocc && !isAlireGNAT) ''

The initialization was originally kept separate to avoid concerns around unset variables. However, the original derivation already allows ccLDFlags/ccCFlags to remain unset when `!nativeTools && !isArocc` is false, while still later expanding:

```nix
+ ''
  echo "''${ccLDFlags[*]}" >> $out/nix-support/cc-ldflags
  echo "''${ccCFlags[*]}" >> $out/nix-support/cc-cflags
''
```

Since that behavior already exists, guarding the initialization with `!nativeTools && !isArocc && !isAlireGNAT` should be equivalent.
