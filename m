From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Mon, 26 Oct 2026 09:46:46 +0000
Message-ID: <578983.rc4375859029@nixpkgs.nixlore.dev>
In-Reply-To: <578983.patch.4bdcb61bdb79@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev> <578983.patch.4bdcb61bdb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983#discussion_r4375859029
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
> @@ -68,12 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "C library for reading/writing high-throughput sequencing data";
>      license = lib.licenses.mit;
> -    homepage = "http://www.htslib.org/";
> +    homepage = "https://www.htslib.org/";
> +    changelog = "https://github.com/samtools/htslib/releases";

```suggestion
    changelog = "https://github.com/samtools/htslib/releases/tag/${finalAttrs.version}";
```
