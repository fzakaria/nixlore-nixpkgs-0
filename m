From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Mon, 25 May 2026 03:06:15 +0000
Message-ID: <522847.rc3295870016@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293330697@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293330697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295870016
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

> Currently testing whether the combination of removing the `extraBuildInputs` of `clang.cc` added here and removing the `binutilsDualAs` compiles `gnat13/14`. If so, may just be worth dropping both for simplicity.

From my experiment, it doesn't work. Whether `binutilsDualAs` is present seems to have no effect on compilation, but clang.cc is a must. Didn't test for gnat13 though.
