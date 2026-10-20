From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: generate cacerts from cacert for JDK 11+
Date: Tue, 20 Oct 2026 23:04:26 +0000
Message-ID: <576518.rc4331263538@nixpkgs.nixlore.dev>
In-Reply-To: <576518.patch.b1e20b25b1ce@nixpkgs.nixlore.dev>
References: <576518@nixpkgs.nixlore.dev> <576518.patch.b1e20b25b1ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576518#discussion_r4331263538
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -341,6 +341,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # cacerts without one, and cannot read password-protected certificates.
> +    + lib.optionalString atLeast11 ''
> +      mkdir "$NIX_BUILD_TOP/cacerts-gen"
> +      pushd "$NIX_BUILD_TOP/cacerts-gen"
> +      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
> +        ${jre-generate-cacerts} ${jdk-bootstrap'.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
> +      popd
> +      configureFlags+=("--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts")

It feels like `$NIX_BUILD_TOP/cacerts-gen` should be its own variable so it isn't repeated here, but adding a variable feels a bit extra, so it's probably fine as is.
