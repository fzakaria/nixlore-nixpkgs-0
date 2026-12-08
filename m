From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:17:12 +0000
Message-ID: <598551.rc4838444115@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.16376bbb2128@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.16376bbb2128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838444115
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208091712.gnztvNJTCEKmlA2B1__tIW-eB-KKKOiSd22CCr_dxRU@z>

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

Not blocking: I think the `grep`/`sed` command can be collapsed to a single `sed` command, and the `cat` can be avoided with a `tee`:

```bash
make -C"$out" version | sed -n 's/Version: //p' | tee "$out"/VERSION
```
