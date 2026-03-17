From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove use of `texlive.combine` in preparation for deprecation
Date: Tue, 17 Mar 2026 22:26:41 +0000
Message-ID: <500729.rc2949864391@nixpkgs.nixlore.dev>
In-Reply-To: <500729.patch.75c4fc2f6ea0@nixpkgs.nixlore.dev>
References: <500729@nixpkgs.nixlore.dev> <500729.patch.75c4fc2f6ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729#discussion_r2949864391
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -51,7 +51,7 @@
>    inkstitch = callPackage ./extensions/inkstitch { };
>    silhouette = callPackage ./extensions/silhouette { };
>    textext = callPackage ./extensions/textext {
> -    pdflatex = texlive.combined.scheme-basic;
> -    lualatex = texlive.combined.scheme-basic;
> +    pdflatex = texlive.schemes.texliveBasic;

```suggestion
    pdflatex = texliveBasic;
```
Schemes are exported at the top level, where they are searchable (https://search.nixos.org/packages?channel=unstable&query=texlive), whereas `texlive.schemes` is undocumented, and more of an implementation detail, really.
