From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman: 3.19.1 -> 3.20.1; barman: fix build failure on darwin
Date: Tue, 06 Oct 2026 17:03:38 +0000
Message-ID: <564426.rc4198204306@nixpkgs.nixlore.dev>
In-Reply-To: <564426.rc4173983135@nixpkgs.nixlore.dev>
References: <564426@nixpkgs.nixlore.dev> <564426.rc4173983135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564426#discussion_r4198204306
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
> @@ -82,11 +80,53 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    meta = {
>      description = "Backup and Recovery Manager for PostgreSQL";
> -    homepage = "https://www.pgbarman.org/";
> +    longDescription = ''

I have reduced it, but would be nice if there's some sort of lint check or nix formatter check on `meta.longDescription` if there should be a character limit. At the moment, documentation states [1]:

```
An arbitrarily long description of the package in [CommonMark](https://commonmark.org/) Markdown.
```

[1] https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-longDescription
