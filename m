From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: use cacert bundle instead of vendored CA bundle
Date: Thu, 22 Oct 2026 12:01:57 +0000
Message-ID: <577130.rc4348050236@nixpkgs.nixlore.dev>
In-Reply-To: <577130.rc4343561285@nixpkgs.nixlore.dev>
References: <577130@nixpkgs.nixlore.dev> <577130.rc4343561285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577130#discussion_r4348050236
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

I've symlinked `ca-bundle.crt` instead and added a `rm` before it that should fail if the file is not there
