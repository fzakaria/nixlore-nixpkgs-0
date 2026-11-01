From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Sun, 01 Nov 2026 14:38:03 +0000
Message-ID: <578983.rc4436075123@nixpkgs.nixlore.dev>
In-Reply-To: <578983.patch.4bdcb61bdb79@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev> <578983.patch.4bdcb61bdb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983#discussion_r4436075123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
> @@ -68,12 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # The ref-cache test starts loopback HTTP servers, which fail in the Darwin
> +  # sandbox. Skip only that test.
> +  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "REF_CACHE_TEST_OPTS="
> +  ];

```suggestion
  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    # The ref-cache test starts loopback HTTP servers, which fail in the Darwin
    # sandbox. Skip only that test.
    "REF_CACHE_TEST_OPTS="
```
mega nit
