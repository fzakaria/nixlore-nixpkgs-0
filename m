From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: generate cacerts from cacert
Date: Fri, 23 Oct 2026 05:25:31 +0000
Message-ID: <577594.rc4356415748@nixpkgs.nixlore.dev>
In-Reply-To: <577594.patch.e3f41e9b3cef@nixpkgs.nixlore.dev>
References: <577594@nixpkgs.nixlore.dev> <577594.patch.e3f41e9b3cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577594#discussion_r4356415748
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -123,12 +125,23 @@ jdk.overrideAttrs (
> [...]
> +    preBuild = ''
> +      gradleConfigureHook
> +
> +      mkdir "$NIX_BUILD_TOP/cacerts-gen"
> +      pushd "$NIX_BUILD_TOP/cacerts-gen"
> +      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
> +        ${jre-generate-cacerts} ${jdk.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
> +      popd

```suggestion
     (
       cd "$NIX_BUILD_TOP/cacerts-gen"
       JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
        ${jre-generate-cacerts} ${jdk.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
      )
```

(untested)
