From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:15:42 +0000
Message-ID: <598551.rc4838425158@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.16376bbb2128@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.16376bbb2128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838425158
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208091542.MW1OPrLPmXtq6SnGpficNPlrAvUpASFwzAO1SHPndIc@z>

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -17,14 +17,19 @@ stdenv.mkDerivation {
> [...]
>    strictDeps = true;
>  
> -  nativeBuildInputs = [
> -    gitMinimal
> -  ];
> +  preConfigure = ''
> +    appendToVar makeFlags "VERSION=$(cat VERSION)"
> +  '';

Not blocking: `VERSION="$(<VERSION)"` avoids an unnecessary `cat` invocation.
