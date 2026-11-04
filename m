From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:07:19 +0000
Message-ID: <583190.rc4468530104@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468530104
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  patches = [
> +    # basis_universal does not provide proper cmake install target, not a basisuConfig.cmake for downstream consumption
> +    # This patch is from the unmerged https://github.com/BinomialLLC/basis_universal/pull/420 PR
> +    (fetchpatch {
> +      url = "https://github.com/BinomialLLC/basis_universal/commit/8c4c65b6ed079a3a012a895b10d044fd9452dea5.patch";
> +      hash = "sha256-ksISAzxyEXnTs6/wVjLYX3C/rDctgxdNmGCNqPD8FQM="; # Replace with the patch hash (or use lib.fakeHash to let Nix find it)
> +    })

unmerged PRs can easily disappear, so please download that .patch file and put it in this directory, then eg. :
```suggestion
    ./cmake-install-and-exports.patch
```
