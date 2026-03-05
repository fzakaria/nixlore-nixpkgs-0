From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 06:42:35 +0000
Message-ID: <496792.rc2887976335@nixpkgs.nixlore.dev>
In-Reply-To: <496792.patch.b69c072c5616@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.patch.b69c072c5616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2887976335
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto-slab/package.nix b/pkgs/by-name/ro/roboto-slab/package.nix
> @@ -1,28 +1,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "googlefonts";
>      repo = "robotoslab";
>      rev = "baeeba45e0c3ccdcfb6a70dc564785941aafef5d";
> -    sha256 = "1v6z0a2xgwgf9dyj62sriy8ckwpbwlxkki6gfax1f4h4livvzpdn";
> +    hash = "sha256-J3Frgc3/RpiAOU1SQEXLd7zeUdjEUgMKAJ9rBQuheOk=";
> +    rootDir = "fonts";

Don't use `rootDir = fonts";`

Instead add a `postPatch` section where the unwanted fonts get removed.

```nix
postPatch = ''
  rm -r ./old
'';
```
