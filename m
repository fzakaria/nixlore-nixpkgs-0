From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Thu, 16 Apr 2026 22:58:18 +0000
Message-ID: <508042.rc3096854818@nixpkgs.nixlore.dev>
In-Reply-To: <508042.patch.56e1b6425ae2@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.patch.56e1b6425ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3096854818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modelio/package.nix b/pkgs/by-name/mo/modelio/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    # Remove upstream's blanket TLS error suppression
> +    substituteInPlace $out/opt/modelio/modelio.ini \
> +      --replace-fail "-Dorg.eclipse.swt.internal.webkitgtk.ignoretlserrors=true" ""
> +
> +    #change dark theme to light theme as the text isn't readable in dark themes GTK_THEME "Adwaita:light" isn't enough
> +    # https://github.com/ModelioOpenSource/Modelio/issues/59
> +    cp $out/opt/modelio/plugins/org.eclipse.ui.themes_1.2.1200.v20201112-1139/css/e4_basestyle.css $out/opt/modelio/plugins/org.eclipse.ui.themes_1.2.1200.v20201112-1139/css/e4-dark_linux.css

```suggestion
    # change dark theme to light theme as the text isn't readable in dark themes GTK_THEME "Adwaita:light" isn't enough
    # https://github.com/ModelioOpenSource/Modelio/issues/59
    cp $out/opt/modelio/plugins/org.eclipse.ui.themes_1.2.1200.v20201112-1139/css/{e4_basestyle,e4-dark_linux}.css
```
