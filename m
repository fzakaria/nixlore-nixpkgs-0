From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fixes the onset detection when started from the desktop
Date: Wed, 21 Jan 2026 15:03:07 +0000
Message-ID: <482022.rc2712973632@nixpkgs.nixlore.dev>
In-Reply-To: <482022@nixpkgs.nixlore.dev>
References: <482022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482022#discussion_r2712973632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
> @@ -45,5 +45,8 @@ stdenv.mkDerivation {
>        mkdir -p $out/bin
>        cp ${wrapper} $out/bin/bitwig-studio
>        cp -r ${bitwig-studio-unwrapped}/share $out
> +      substitute ${bitwig-studio-unwrapped}/share/applications/com.bitwig.BitwigStudio.desktop \
> +        $out/share/applications/com.bitwig.BitwigStudio.desktop \
> +        --replace-fail "Exec=bitwig-studio" "Exec=$out/bin/bitwig-studio"

```suggestion
      cp ${bitwig-studio-unwrapped}/share/applications/com.bitwig.BitwigStudio.desktop \
        $out/share/applications/com.bitwig.BitwigStudio.desktop
```
we do not want to use absolute paths here as many dekstops do not update those when updating your system right away.
