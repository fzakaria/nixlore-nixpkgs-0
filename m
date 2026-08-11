From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.fio: fixup static build
Date: Tue, 11 Aug 2026 06:11:06 +0000
Message-ID: <551361.rc3755631006@nixpkgs.nixlore.dev>
In-Reply-To: <551361.patch.de580f082973@nixpkgs.nixlore.dev>
References: <551361@nixpkgs.nixlore.dev> <551361.patch.de580f082973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551361#discussion_r3755631006
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
> @@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
>    ++ lib.optional withLibnbd libnbd;
>  
> +  patches = [
> +    # https://github.com/axboe/fio/pull/2097
> +    (fetchpatch2 {
> +      url = "https://github.com/axboe/fio/pull/2097.patch";

PR patches should either reference the merged commit directly if merged or be copied into nixpkgs if unmerged.
In this case the PR is merged and the merged commit rev is `a84eece62edd46c1f4c8047f1052ac6181fc8b3e`.
Also, `fetchpatch2` must use the full_index parameter for Github patches.

```suggestion
      url = "https://github.com/axboe/fio/commit/a84eece62edd46c1f4c8047f1052ac6181fc8b3e.patch?full_index=1";
```
