From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 18:58:36 +0000
Message-ID: <498942.rc2997059935@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997059935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    # Copy Python application source
> +    cp -r shelfmark $out/share/shelfmark
> +
> +    # Data files (e.g. book-languages.json) expected at PROJECT_ROOT/data/
> +    cp -r data $out/share/data
> +
> +    # frontend-dist must be a sibling of shelfmark/ (PROJECT_ROOT detection)
> +    cp -r ${frontend} $out/share/frontend-dist

```suggestion
    ln -s ${finalAttrs.passthru.frontend} $out/share/frontend-dist
```
