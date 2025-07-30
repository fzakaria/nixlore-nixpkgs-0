From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Wed, 30 Jul 2025 00:52:22 +0000
Message-ID: <429463.rc2241305204@nixpkgs.nixlore.dev>
In-Reply-To: <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2241305204
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +      --set GTK_THEME 'Adwaita' \
> +      --set _JAVA_AWT_WM_NONREPARENTING '1' \
> +      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=lcd' \
> +      --add-flags "-jar $out/share/${pname}/${pname}.jar" \
> +
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/${finalAttrs.pname}
    cp -r ./target/* $out/share/${finalAttrs.pname}

    # GTK_THEME is not just set to adwaita, but to the *light* adwaita because otherwise the application is sort of unusable. the terminal still has unreadable text though (light on light).
    # Without _JAVA_AWT_WM_NONREPARENTING, if you launch filius, it's just a white window, i.e. broken.
    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
      --set GTK_THEME 'Adwaita' \
      --set _JAVA_AWT_WM_NONREPARENTING '1' \
      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=lcd' \
      --add-flags "-jar $out/share/${finalAttrs.pname}/${finalAttrs.pname}.jar" \

    runHook postInstall
  '';
```
