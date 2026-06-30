From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_pdfcpu:_0.12.1_=E2=86=92_0.13.0?=
Date: Tue, 30 Jun 2026 18:13:10 +0000
Message-ID: <536888.rc3500941062@nixpkgs.nixlore.dev>
In-Reply-To: <536888.rc3497135347@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev> <536888.rc3497135347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888#discussion_r3500941062
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
> @@ -33,12 +33,12 @@ buildGoModule (finalAttrs: {
>      postFetch = ''
>        cd "$out"
>        git rev-parse HEAD > $out/COMMIT
> -      git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE
> +      git log -1 --pretty=%cd --date=format:'%Y-%m-%d %H:%M:%S %Z' > $out/SOURCE_DATE

Otherwise the version check fails since upstream changed the format of the date reported by the `version` subcommand (see https://github.com/pdfcpu/pdfcpu/commit/d27afe2392f0c07705211b97759bfe5e93ef45c0#diff-5f8cf4c5fe284c7b51fbe3279c78861dc773ff21af2acf5dd79c8c33e30f7593R237):

```
       > checking the version print of pdfcpu
       > version output did not contain expected part 2026-06-09T15:31:40Z . Output was:
       > installing user font:
       > Roboto-Regular
       > version: v0.13.0 dev
       >  config: /build/.home/.config/pdfcpu/config.yml
       >  commit: 198b38fecb5b92bad1fa100fec6071def1aa3ef7
       >    date: 2026-06-09 15:31:40 UTC
       >      go: go1.26.4 
```

but I think the changes I proposed aren't as good as they could be, let me mull it over…
