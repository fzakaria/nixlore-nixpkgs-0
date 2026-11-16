From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Mon, 16 Nov 2026 17:24:07 +0000
Message-ID: <570813.rc4589096717@nixpkgs.nixlore.dev>
In-Reply-To: <570813.patch.962bfd534939@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev> <570813.patch.962bfd534939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#discussion_r4589096717
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -123,6 +123,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    local flagsArray=(
> +        ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
> +        SHELL="$SHELL"
> +    )
> +    concatTo flagsArray makeFlags buildFlags
> +    echoCmd 'build flags' "''${flagsArray[@]}";
> +    make ''${makefile:+-f $makefile} "''${flagsArray[@]}" configure
> +  '';

I think it's a lot simpler than this. Release tarballs ship a pre-generated configure script but source checkouts don't, so always regenerate it (as Git's INSTALL describes) to allow overriding `src`. As long as `autoconf` is in the `nativeBuildInputs` I think this is all that's needed.

```suggestion
    preConfigure = ''
      make configure
    '';
```
