From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Mon, 27 Oct 2025 19:40:30 +0000
Message-ID: <455760.rc2466870632@nixpkgs.nixlore.dev>
In-Reply-To: <455760.rc2466825149@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev> <455760.rc2466825149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#discussion_r2466870632
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -64,10 +61,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    ./macvim.patch
> +    # Xcode 26.0 sets *_DEPLOYMENT_TARGET env vars for all platforms in shell script build phases.
> +    # This breaks invocations of clang in those phases, as they target the wrong platform.
> +    # Note: The shell script build phase in question uses /bin/zsh.
> +    # This also adds --jobs=1 to the shell script build phase invocation of `make` as running in
> +    # parallel is causing the gvim.1 manpage to go missing.
> +    ./macvim-xcode26.patch

Not by me, I only have employer approval for nixpkgs, not for arbitrary projects. It wouldn't surprise me if MacVim already has a fix on its development branch though, I haven't gone looking.
