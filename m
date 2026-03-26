From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Thu, 26 Mar 2026 15:59:14 +0000
Message-ID: <490290.rc2996021747@nixpkgs.nixlore.dev>
In-Reply-To: <490290.rc2956502116@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev> <490290.rc2956502116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#discussion_r2996021747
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

It is the same reason why we do not take pname and substitute it in all possible places: Just because we have a string that matches another string we do not need to use it everywhere. If the program is restructured or receives a wrapper or something, we probably still want to copy the same icon file and create the same binary even if mainProgram changed. Also for icons the filename matches a name in the desktop file, not the binary name.
