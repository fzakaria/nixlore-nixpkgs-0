From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Sun, 01 Nov 2026 14:37:38 +0000
Message-ID: <578983.rc4436073726@nixpkgs.nixlore.dev>
In-Reply-To: <578983.patch.9b849534d4ff@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev> <578983.patch.9b849534d4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983#discussion_r4436073726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
> @@ -53,17 +53,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "Tools for manipulating BCF2/VCF/gVCF format, SNP and short indel sequence variants";
>      license = lib.licenses.mit;
> -    homepage = "http://www.htslib.org/";
> +    homepage = "https://www.htslib.org/";
> +    changelog = "https://github.com/samtools/bcftools/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/samtools/bcftools/releases/tag/${finalAttrs.src.tag}";
```
Nit
