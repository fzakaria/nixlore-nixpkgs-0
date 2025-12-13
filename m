From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Sat, 13 Dec 2025 16:33:48 +0000
Message-ID: <467150.rc2616401013@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2616401013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${lockFile} Cargo.lock
> +    # TODO: remove when https://github.com/NixOS/nixpkgs/pull/454434 is merged into master
> +    substituteInPlace main.py \
> +      --replace-fail "] = []," "] = None,"
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "click>=8.3" "click"

Use `pythonRelaxDeps`.
