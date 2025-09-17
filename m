From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Wed, 17 Sep 2025 13:39:06 +0000
Message-ID: <437528.rc2355563801@nixpkgs.nixlore.dev>
In-Reply-To: <437528.patch.55ef7dad4220@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev> <437528.patch.55ef7dad4220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#discussion_r2355563801
X-GitHub-Login: philiptaron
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

My impression is that this password was always ephemeral and this constant is just as good as the previous random value. Is that correct?
