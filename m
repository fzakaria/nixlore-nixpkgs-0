From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installFonts: provide a default installPhase
Date: Sun, 31 May 2026 22:27:29 +0000
Message-ID: <526518.rc3331027778@nixpkgs.nixlore.dev>
In-Reply-To: <526518.rc3330996205@nixpkgs.nixlore.dev>
References: <526518@nixpkgs.nixlore.dev> <526518.rc3330996205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526518#discussion_r3331027778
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

Fix could look like:
```nix
# Default installPhase so font packages needn't hand-write one just to skip
# stdenv's `make install` (font sources often ship a Makefile with no install
# target, so `make install` errors out). We can't define a function named
# `installPhase` here — stdenv defines its own after setup hooks load and would
# clobber ours — so we point the installPhase *variable* at a helper. runPhase
# evals that variable at install time, so the helper runs late enough to inspect
# the configured source tree. The -z guard still lets a package's own attr win.
if [ -z "${installPhase:-}" ]; then
  installPhase=installFontsInstallPhase
fi

# Only run `make install` when an `install` target actually exists, so we never
# silently skip a working one — and never fail on a Makefile that lacks it.
# Set dontInstallFontsMakeInstall=1 to force fonts-only even if a target exists.
installFontsInstallPhase() {
  if [[ -z "${dontInstallFontsMakeInstall:-}" ]] \
    && [[ -n "${makefile:-}" || -e Makefile || -e makefile || -e GNUmakefile ]] \
    && make ${makefile:+-f "$makefile"} -n install >/dev/null 2>&1; then
    installPhase          # a real target exists → stdenv's normal make-install path
  else
    runHook preInstall    # no usable target → just the font hook (installFonts)
    runHook postInstall
  fi
}
```
