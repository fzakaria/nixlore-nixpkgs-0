From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: add patch for CVE-2026-135167
Date: Fri, 27 Nov 2026 23:45:07 +0000
Message-ID: <593437.rc4724444006@nixpkgs.nixlore.dev>
In-Reply-To: <593437.patch.585dfeded17d@nixpkgs.nixlore.dev>
References: <593437@nixpkgs.nixlore.dev> <593437.patch.585dfeded17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593437#discussion_r4724444006
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
> @@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "CVE-2026-135167";
> +      url = "https://github.com/LibRaw/LibRaw/commit/d270dbf557ff1f68757e1b93a84b91c3c1a13ce7.patch";
> +      hash = "sha256-pj2zKiJJcbdHmnrXIUOty+xthLTHmuMweDVFonzUVAw=";

```suggestion
      url = "https://github.com/LibRaw/LibRaw/commit/d270dbf557ff1f68757e1b93a84b91c3c1a13ce7.patch?full_index=1";
      hash = "sha256-1bkUNgeZzDVMHEzX/R5Cg4EDpG2+5MkZpZLFUh9VO5A=";
```

This is more stable as the length of the index might change. See #257446, and pkgs/README.md
