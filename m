From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 01:57:07 +0000
Message-ID: <458755.rc2501431772@nixpkgs.nixlore.dev>
In-Reply-To: <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.patch.14ae8ab138cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2501431772
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -11,45 +11,55 @@
> [...]
>      (fetchpatch {
>        url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0003-Use-system-version-of-liblz4.patch";
> -      sha256 = "xi+GyFn9PEjLgbJeAIEmsbp7ut9G9KIBkVulyT3nfsg=";
> +      hash = "sha256-xi+GyFn9PEjLgbJeAIEmsbp7ut9G9KIBkVulyT3nfsg=";
>      })
>      # Fix LZ4 string separator issue, see: https://github.com/flann-lib/flann/pull/480
>      (fetchpatch {
> -      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";

I think `full_index=1` is applicable for `fetchpatch2` only (and `fetchpatch2` is now discouraged)? Here's from docs:

```
> [!Warning]
> If the patch file contains short commit hashes, use `fetchpatch` instead of `fetchpatch2` ([tracking issue](https://github.com/NixOS/nixpkgs/issues/257446)).
> This is the case if the patch contains a line similar to `index 0c97fcc35..f533e464a 100644`.
> Depending on the patch source it is possible to expand the commit hash, in which case using `fetchpatch2` is acceptable (e.g. GitHub supports appending `?full_index=1` to the URL, as seen above).
```

I think these github patches use short commit hashes.
