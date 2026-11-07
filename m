From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: generate cacerts from cacert
Date: Sat, 07 Nov 2026 11:35:07 +0000
Message-ID: <577093.rc4501517217@nixpkgs.nixlore.dev>
In-Reply-To: <577093.patch.d47d575cc343@nixpkgs.nixlore.dev>
References: <577093@nixpkgs.nixlore.dev> <577093.patch.d47d575cc343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577093#discussion_r4501517217
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -75,145 +77,168 @@ let
> [...]
> +        # regenerate cacerts from cacert, as openjdk/generic.nix does
> +        + lib.optionalString regenerateCacerts ''
> +          autoPatchelf -- "$out"
> +
> +          pushd "$out/${lib.optionalString isJdk8 "jre/"}lib/security"
> +          rm cacerts
> +          JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
> +            ${jre-generate-cacerts} "$out/bin/keytool" ${cacert}/etc/ssl/certs/ca-bundle.crt

I think this would break cross-compilation, though I'm not sure it works at the moment anyway.
