From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymupdf: 1.26.4 -> 1.26.6
Date: Sat, 15 Nov 2025 18:07:35 +0000
Message-ID: <461885.rc2530048117@nixpkgs.nixlore.dev>
In-Reply-To: <461885.rc2530016398@nixpkgs.nixlore.dev>
References: <461885@nixpkgs.nixlore.dev> <461885.rc2530016398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461885#discussion_r2530048117
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -45,31 +44,45 @@ let
> [...]
> +      --replace-fail "ret.append('swig')" "pass" \
> +      --replace-fail "ret.append('swig==4.3.1')" "pass"
>    '';
>  
> -  nativeBuildInputs = [
> +  # `build_extension` passes arguments to `$LD` that are meant for `c++`.
> +  # When `LD` is not set, `build_extension` falls back to using `c++` in `PATH`.
> +  # See https://github.com/pymupdf/PyMuPDF/blob/1.26.5/pipcl.py#L2008 for details.

I see the problem now. Is https://github.com/pymupdf/PyMuPDF/blob/1.26.6/pipcl.py#L1896 where the problematic arguments are added?
