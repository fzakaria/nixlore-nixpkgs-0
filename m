From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 12:06:59 +0000
Message-ID: <577595.rc4359330327@nixpkgs.nixlore.dev>
In-Reply-To: <577595.patch.721434361695@nixpkgs.nixlore.dev>
References: <577595@nixpkgs.nixlore.dev> <577595.patch.721434361695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577595#discussion_r4359330327
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
> @@ -109,6 +111,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    for cacerts in $out/eclipse/plugins/org.eclipse.justj.openjdk.*/jre/lib/security/cacerts; do
> +      [ -e "$cacerts" ] || continue
> +      pushd "$(dirname "$cacerts")"
> +      rm cacerts
> +      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
> +        ${jre-generate-cacerts} ${jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
> +      popd

nit: I usually prefer `(cd x; ...)` to `pushd x; ...; popd`, but either works:


```suggestion
      (
        cd "$(dirname "$cacerts")"
        rm cacerts
        JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
          ${jre-generate-cacerts} ${jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
      )
```
