From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Thu, 28 Aug 2025 19:24:23 +0000
Message-ID: <437985.rc2308335994@nixpkgs.nixlore.dev>
In-Reply-To: <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2308335994
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
> @@ -42,128 +43,105 @@ let
> [...]
> -  version = "unstable-${version}"; # TODO (aseipp): kill 'unstable' once a non-prerelease is made
> +  version = "unstable-${buildHashes.version}"; # TODO (aseipp): kill 'unstable' once a non-prerelease is made
> +
>    srcs = [
> -    buck2-src
> -    rust-project-src
> +    # the platform-specific, statically linked binary — which is also
> +    # zstd-compressed

"statically linked" and "gnu" are mutually contradictory, please reword. it's statically linked with respect to itself but not with respect to system c libs, thus autopatchelf.
