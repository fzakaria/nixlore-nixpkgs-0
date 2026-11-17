From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Tue, 17 Nov 2026 11:39:55 +0000
Message-ID: <570813.rc4599049050@nixpkgs.nixlore.dev>
In-Reply-To: <570813.rc4589096717@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev> <570813.rc4589096717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#discussion_r4599049050
X-GitHub-Login: me-and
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

The only reason I didn't just call `make configure` is that I didn't want to assume which parts of the flags array are relevant to the configure script, either currently or at some point in the future.

If we take this simpler approach, I'd want to add a comment to explicitly call out that we're not invoking `make` with the normal set of arguments that gets used in the build phase, but otherwise I'd be equally happy with this simpler approach.

(For completeness: the diff in this comment, if applied, would also need the `preBuild` deletion in the original PR to be restored, otherwise I believe the perl-based parts of Git wouldn't be able to reliably find their libraries.)
