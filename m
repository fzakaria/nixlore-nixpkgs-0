From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Mon, 25 May 2026 02:57:38 +0000
Message-ID: <522847.rc3295854550@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293946886@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293946886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295854550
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

Could you please remove the unneeded second `optionalString`? Since they both use the same condition now we can just merge the string, and hoist the comment up with the others.
