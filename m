From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Mon, 08 Jun 2026 23:23:22 +0000
Message-ID: <486632.rc3376907815@nixpkgs.nixlore.dev>
In-Reply-To: <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev> <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#discussion_r3376907815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$prefix/bin" "$out/share/doc/morphe-cli" "$out/share/morphe-cli"
> +    install -Dm644 "$src" $out/share/morphe-cli.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/morphe-cli \
> +      --add-flags "-jar $out/share/morphe-cli.jar" \

```suggestion
      --add-flags "-jar $out/share/morphe/morphe-cli.jar" \
```
