From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.telega: add missing dependencies zlib for new tdlib.
Date: Mon, 01 Dec 2025 13:21:58 +0000
Message-ID: <466789.rc2577058684@nixpkgs.nixlore.dev>
In-Reply-To: <466789.rc2576979926@nixpkgs.nixlore.dev>
References: <466789@nixpkgs.nixlore.dev> <466789.rc2576979926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466789#discussion_r2577058684
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -549,7 +549,10 @@ let
>            # Telega has a server portion for it's network protocol
>            # elisp error
>            telega = (ignoreCompilationError super.telega).overrideAttrs (old: {
> -            buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
> +            buildInputs = old.buildInputs ++ [
> +              pkgs.tdlib
> +              pkgs.zlib

emacs-overlay is necessary. It is only worked in the newest telega and the newest tdlib.

Without this, telega-server will fail to build due to tdlib_zlib_loop.
