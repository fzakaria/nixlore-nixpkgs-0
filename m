From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ngn-k: update package and allow usage on all architectures on linux and freebsd
Date: Tue, 10 Mar 2026 12:58:11 +0000
Message-ID: <498414.rc2911568608@nixpkgs.nixlore.dev>
In-Reply-To: <498414.rc2910618614@nixpkgs.nixlore.dev>
References: <498414@nixpkgs.nixlore.dev> <498414.rc2910618614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498414#discussion_r2911568608
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -58,9 +58,6 @@ stdenv.mkDerivation {
>      homepage = "https://codeberg.org/ngn/k";
>      license = lib.licenses.agpl3Only;
>      maintainers = [ lib.maintainers.sternenseemann ];
> -    platforms = [
> -      "x86_64-linux"
> -      "x86_64-freebsd"
> -    ];
> +    platforms = lib.platforms.all;

I can compile this with no patches on x86_64-darwin, macos big sur (11.7.10), not on aarch64-darwin, sequoia (15.6.1) though - that gives me a different issue than the one in https://codeberg.org/ngn/k/issues/67

I'll leave out darwin for now and only leave linux and freebsd
