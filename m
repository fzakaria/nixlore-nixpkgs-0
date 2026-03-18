From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Wed, 18 Mar 2026 22:06:52 +0000
Message-ID: <490290.rc2956502116@nixpkgs.nixlore.dev>
In-Reply-To: <490290.patch.d3fb03603571@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev> <490290.patch.d3fb03603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#discussion_r2956502116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -34,16 +34,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -      --add-flags ${finalAttrs.src} --add-flags run
> +    phome=$out/share/kataswa-shoujo-re-engineered
> +    mkdir -p $phome
> +    cp -r game $phome
> +    find $phome -type f -name "*.rpy" -delete
> +    makeWrapper ${lib.getExe renpy} $out/bin/${finalAttrs.meta.mainProgram} \
> +      --add-flags $phome --add-flags run
>      install -D $src/web-icon.png $out/share/icons/hicolor/512x512/apps/${finalAttrs.meta.mainProgram}.png

```suggestion
    makeWrapper ${lib.getExe renpy} $out/bin/katawa-shoujo-re-engineered \
      --add-flags $phome --add-flags run
    install -D $src/web-icon.png $out/share/icons/hicolor/512x512/apps/katawa-shoujo-re-engineered.png
```
that is indirect just the same as the pname missuse
