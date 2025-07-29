From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 06:36:21 +0000
Message-ID: <426156.rc2238681350@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238681350
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/apps/pdf-viewer/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/apps/pdf-viewer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pythonDeps =
> +    ps: with ps; [
> +      packaging
> +      pymupdf
> +    ];
> +
> +  otherDeps = pkgs: [ ];

```suggestion

  otherDeps = [ ];
```

This can avoid passing `pkgs` as an argument.

We do this (`ps: [ ... ]`) for python packages because each python interpreter has its own package set.
