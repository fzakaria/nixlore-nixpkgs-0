From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: provide a default installPhase
Date: Sun, 31 May 2026 23:18:10 +0000
Message-ID: <526518.rc3331093637@nixpkgs.nixlore.dev>
In-Reply-To: <526518.rc3330996205@nixpkgs.nixlore.dev>
References: <526518@nixpkgs.nixlore.dev> <526518.rc3330996205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526518#discussion_r3331093637
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -22,6 +22,14 @@
> [...]
> +# Default installPhase so font packages needn't hand-write one just to skip
> +# stdenv's `make install` (font sources often ship a Makefile with no install
> +# target). Must be a variable, not a function: stdenv defines installPhase()
> +# after setup hooks load. The -z guard lets a package's own installPhase win.
> +if [ -z "${installPhase:-}" ]; then
> +  installPhase=$'runHook preInstall\nrunHook postInstall'
> +fi
> +

My agent also checked upstream repos for all consumers of installFontsHook and told me there are no `make install` phases that we want to use, but i cannot claim that with 100% certanty
