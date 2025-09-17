From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Wed, 17 Sep 2025 13:47:10 +0000
Message-ID: <437528.rc2355589615@nixpkgs.nixlore.dev>
In-Reply-To: <437528.rc2355563801@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev> <437528.rc2355563801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#discussion_r2355589615
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -60,10 +62,10 @@ let
> [...]
> -          keyStoreFile="$(mktemp -d)/keystore"
> -          keyStorePwd="$(head -c10 /dev/random | base32)"
> -          echo y | ${jdk}/bin/keytool -importcert -file "$NIX_SSL_CERT_FILE" -alias alias -keystore "$keyStoreFile" -storepass "$keyStorePwd"
> -          MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=$keyStoreFile -Djavax.net.ssl.trustStorePassword=$keyStorePwd"
> +          echo "using ''${NIX_SSL_CERT_FILE-} as trust store"
> +          ${jre-generate-cacerts} ${jdk}/lib/openjdk/bin/keytool $NIX_SSL_CERT_FILE
> +
> +          MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=cacerts -Djavax.net.ssl.trustStorePassword=changeit"

“changeit” is the default value for Java Keystores, if someone scans it with a security tool it might complain.  

Given it’s a truststore (so not storing private keys) and it’s read-only through it being nix-ed, the concerns about exposing secrets or injecting untrusted certs are mitigated.
