From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: inherit arguments from texlive
Date: Mon, 16 Mar 2026 09:11:18 +0000
Message-ID: <499903.rc2939042918@nixpkgs.nixlore.dev>
In-Reply-To: <499903.patch.dfb412e54aa0@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev> <499903.patch.dfb412e54aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903#discussion_r2939042918
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -651,7 +652,7 @@ rec {
>        "--disable-debug"
>      ];
>  
> -    GS = "${ghostscript}/bin/gs";
> +    GS = "${ghostscript_headless}/bin/gs";

```suggestion
    GS = lib.getExe ghostscript_headless;
```

Not sure if there is a consensus about what version is preferred throughout `nixpkgs`, but at least I somewhat prefer this one.
