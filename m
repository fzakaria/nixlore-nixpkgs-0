From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Sun, 31 Aug 2025 20:42:57 +0000
Message-ID: <437985.rc2312620614@nixpkgs.nixlore.dev>
In-Reply-To: <437985.rc2308335994@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.rc2308335994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2312620614
X-GitHub-Login: RossSmyth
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

Oh I just didn't change this after the change from musl to gnu
