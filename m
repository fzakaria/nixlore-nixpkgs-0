From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix interpreter paths in contrib scripts
Date: Mon, 24 Aug 2026 11:02:52 +0000
Message-ID: <553198.rc3842853046@nixpkgs.nixlore.dev>
In-Reply-To: <553198.patch.1e8e68e5a934@nixpkgs.nixlore.dev>
References: <553198@nixpkgs.nixlore.dev> <553198.patch.1e8e68e5a934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553198#discussion_r3842853046
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -383,9 +384,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # Also put git-http-backend into $PATH, so that we can use smart
>      # HTTP(s) transports for pushing
>      ln -s $out/libexec/git-core/git-http-backend${stdenv.hostPlatform.extensions.executable} $out/bin/git-http-backend
> -    ln -s $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump
>    ''
>    + lib.optionalString perlSupport ''
> +    makeWrapper $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump \
> +      --prefix PATH : "$out/bin:${perlPackages.perl}/bin:${coreutils}/bin"

I've a mild preference for `lib.makeBinPath [ perlPackages.perl coreutils ]`, but it's very mild.
