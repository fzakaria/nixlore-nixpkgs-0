From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: use cacert bundle instead of vendored CA bundle
Date: Thu, 22 Oct 2026 01:34:58 +0000
Message-ID: <577130.rc4343707398@nixpkgs.nixlore.dev>
In-Reply-To: <577130.rc4343561285@nixpkgs.nixlore.dev>
References: <577130@nixpkgs.nixlore.dev> <577130.rc4343561285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577130#discussion_r4343707398
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
> @@ -104,6 +105,7 @@ stdenv.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>      cp -r . $out
> +    ln -sf ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt $out/share/julia/cert.pem

Possibly, but from what I can tell upstream bundles the no-trust-rules variant? I might be missing something, please let me know if I'm wrong and I'll change it.

FYI here's Claude's explanation on how upstream bundles the pem:

1. Install step, JuliaLang/julia `Makefile` at v1.13.2, line 643: `cp $(build_datarootdir)/julia/cert.pem $(DESTDIR)$(datarootdir)/julia/`, under the comment "Copy over any bundled ca certs we picked up from the system during build".
   https://github.com/JuliaLang/julia/blob/v1.13.2/Makefile#L642-L643
2. Where that file comes from: the stdlib `MozillaCACerts_jll`, version 2026.08.13 in 1.13.2. Its `src/MozillaCACerts_jll.jl` sets `cacert = normpath(Sys.BINDIR, DATAROOTDIR, "julia", "cert.pem")`, so the JLL and `share/julia/cert.pem` are the same bytes.
   https://github.com/JuliaLang/julia/blob/v1.13.2/stdlib/MozillaCACerts_jll/Project.toml
3. Where the JLL gets its bytes: the Yggdrasil recipe downloads `https://curl.haxx.se/ca/cacert-<date>.pem` and installs it verbatim as `share/cacert.pem`.
   https://github.com/JuliaPackaging/Yggdrasil/blob/master/M/MozillaCACerts/build_tarballs.jl
4. That file's format: curl's Mozilla extract, current one dated 2026-10-20: 118 `BEGIN CERTIFICATE` blocks, zero `BEGIN TRUSTED CERTIFICATE` blocks. Plain PEM.
5. How Julia picks the path: NetworkOptions.jl `ca_roots.jl`, `bundled_ca_roots()` returns `share/julia/cert.pem`, used only after `JULIA_SSL_CA_ROOTS_PATH`, `SSL_CERT_DIR`, `SSL_CERT_FILE` and the known system locations have all failed.
   https://github.com/JuliaLang/NetworkOptions.jl/blob/master/src/ca_roots.jl
