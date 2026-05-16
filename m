From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Sat, 16 May 2026 01:24:04 +0000
Message-ID: <486632.rc3251752876@nixpkgs.nixlore.dev>
In-Reply-To: <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev> <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#discussion_r3251752876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p "$prefix/bin" "$out/share/doc/${finalAttr.pname}"
> +
> +    makeWrapper ${jre}/bin/java $out/bin/morphe-cli \
> +      --add-flags "-jar $src" \
> +      --prefix PATH : "$PATH" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
> +
> +    unzip -p "$src" NOTICE > "$out/share/doc/${finalAttr.pname}/NOTICE"

```suggestion
    unzip -p "$src" NOTICE > "$out/share/doc/morphe-cli/NOTICE"
```
pname should not be used like this anymore
