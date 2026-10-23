From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: generate cacerts from cacert
Date: Fri, 23 Oct 2026 05:27:45 +0000
Message-ID: <577594.rc4356428250@nixpkgs.nixlore.dev>
In-Reply-To: <577594.patch.e3f41e9b3cef@nixpkgs.nixlore.dev>
References: <577594@nixpkgs.nixlore.dev> <577594.patch.e3f41e9b3cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577594#discussion_r4356428250
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -123,12 +125,23 @@ jdk.overrideAttrs (
>          # openjdk/generic.nix) while giving Corretto's flags precedence.
>          # Note that the OpenJdK flags contain "--with-boot-jdk=..."!
>          substituteInPlace build.gradle --replace-fail "correttoCommonFlags = [" "correttoCommonFlags = [${jdk_configure_flags} ,"
> -        # Finally, *append* nix-corretto-version specific flags.
> -        gradleFlagsArray+=(-Pcorretto.extra_config="${extra_config}")
> +        # Finally, *append* nix-corretto-version specific flags. They come last,
> +        # so our --with-cacerts-file (see preBuild) overrides Corretto's own.
> +        gradleFlagsArray+=(-Pcorretto.extra_config="${extra_config} --with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts")

```suggestion
        gradleFlagsArray+=(-Pcorretto.extra_config="--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts ${extra_config}")
```

I think the last word should be given to the extra config.
