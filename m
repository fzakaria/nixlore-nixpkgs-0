From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Wed, 09 Dec 2026 11:40:23 +0000
Message-ID: <598551.rc4855884414@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838444115@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838444115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4855884414
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209114023.JdvDsIyyEm6I0bVFWlk3rDT_DDL-tJczt-6mgbqY4Ig@z>

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -17,14 +17,19 @@ stdenv.mkDerivation {
> [...]
>      rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
>      deepClone = true;
> -    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
> +    leaveDotGit = false;
> +    hash = "sha256-/FgXd6CxOa/YAvRmGq/hVrTwYl6CSUAUmS1olaFgYn0=";
> +    postCheckout = ''
> +      make -C"$out" version | grep "Version: " | sed 's/Version: //' > "$out"/VERSION
> +      cat "$out"/VERSION

It turns out that the `uradvd`'s previous hash mismatch is independent to its hash mismatch here, and the hash mismatch here is caused by the `/p` in the `sed` command resulting in the version to be repeated twice.
It is now fixed.

If the package is removed before this PR lands, I'll rebase this feature branch accordingly.
