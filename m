From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Mon, 12 Jan 2026 19:09:24 +0000
Message-ID: <477825.rc2683539311@nixpkgs.nixlore.dev>
In-Reply-To: <477825.rc2683486556@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.rc2683486556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2683539311
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
> @@ -113,9 +104,17 @@ stdenv.mkDerivation {
> [...]
> -  preBuild = ''
> -    # fix LV2 build
> -    HOME=$(mktemp -d)
> +  patches = [
> +    # fiddle~.c prevents building with gcc15. Upstream puredata has fixed this issue,
> +    # but downstream vendored Plugdata has not implemented the patch yet.
> +    # This backports the patch.
> +    ./fix-fiddle.patch

wow i never knew that existed tysm
