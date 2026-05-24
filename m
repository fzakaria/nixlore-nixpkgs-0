From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 05:28:55 +0000
Message-ID: <522847.rc3293946886@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3293946886
X-GitHub-Login: sempiternal-aurora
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

```suggestion
    #
    # Injecting CFlags and LDFlags causes duplicate rpath at linking
    # stage for Alire GNAT. Skip adding flags here.
    + optionalString (!nativeTools && !isArocc && !isAlireGNAT) ''
     ccLDFlags=()
     ccCFlags=()
```
Do we need the `ccCFlags` initialised now? You've removed the `ccCFlags` addition below in the `langAda` section, so I don't think it's used anywhere?
