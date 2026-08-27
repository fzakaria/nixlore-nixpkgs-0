From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Thu, 27 Aug 2026 11:54:31 +0000
Message-ID: <551143.rc3871442951@nixpkgs.nixlore.dev>
In-Reply-To: <551143.rc3864430978@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev> <551143.rc3864430978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#discussion_r3871442951
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
> @@ -10,19 +10,18 @@
> [...]
> +    url = "mirror://sourceforge/scidvspc/scid_vs_pc-${finalAttrs.version}.tgz";
>      hash = "sha256-aWN1w46dOW7VMACs8huvUsACtk3ggIS6BZ51BM9k+VM=";
>    };
>  
>    postPatch = ''
>      substituteInPlace configure Makefile.conf \
> -      --replace "~/.fonts" "$out/share/fonts/truetype/Scid" \
> -      --replace "which fc-cache" "false"

The top of those two is still there (but with `--replace-fail` and without the trailing backslash) and the bottom one failed when I introduced `--replace-fail`, so apparently the string is no longer present.
