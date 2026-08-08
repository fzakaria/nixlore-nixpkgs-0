From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 13:26:08 +0000
Message-ID: <540077.rc3740751646@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.102e5f493779@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.102e5f493779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3740751646
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    mapfile -t jar_paths < <(find build/libs -maxdepth 1 -name '*.jar' ! -name '*plain.jar')
> +    if [ "''${#jar_paths[@]}" -ne 1 ]; then
> +      printf 'Expected exactly one executable jar, found %s:\n' "''${#jar_paths[@]}" >&2
> +      printf '  %s\n' "''${jar_paths[@]}" >&2
> +      exit 1
> +    fi
> +    install -Dm444 "''${jar_paths[0]}" $out/share/grimmory/grimmory.jar

This can be vastly simplified by using `APP_VERSION` environment variable that the upstream gradle build supports.

```suggestion
  env.APP_VERSION = finalAttrs.version;

  installPhase = ''
    runHook preInstall

    install -Dm444 build/libs/backend-${finalAttrs.version}.jar $out/share/grimmory/grimmory.jar
```
