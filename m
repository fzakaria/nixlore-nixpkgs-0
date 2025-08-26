From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Tue, 26 Aug 2025 21:52:02 +0000
Message-ID: <435467.c3225841654@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3225841654
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a look at the `generate-cacerts.pl` in [generic.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/openjdk/generic.nix#L558-L563), it's specifically [tagged for jdk < 11](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/openjdk/generic.nix#L523)...  it produces a PEM file with password hardcoded as `changeit` (the java default)
```nix
keyStorePwd="changeit" # "$(head -c10 /dev/random | base32)"
# echo y | ${jdk}/bin/keytool -importcert -file "$NIX_SSL_CERT_FILE" -alias alias -keystore "$keyStoreFile" -storepass "$keyStorePwd"
${pkgs.perl}/bin/perl ${pkgs.openjdk}/8/generate-cacerts.pl ${jdk}/bin/keytool $keyStoreFile
MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=$keyStoreFile -Djavax.net.ssl.trustStorePassword=$keyStorePwd -Djavax.net.ssl.trustStoreType=PKCS12"
```
^- This is what I was thinking about, but `generate-cacerts.pl` is actually from the jdk nixpkg source not `${pkgs.openjdk}`; so I'm not sure how we should reference it or **if** we should; were you thinking we should copy it to `pkgs/by-name/ma/maven`?
