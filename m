From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Thu, 16 Apr 2026 22:58:55 +0000
Message-ID: <508042.rc3096857067@nixpkgs.nixlore.dev>
In-Reply-To: <508042.patch.56e1b6425ae2@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.patch.56e1b6425ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3096857067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modelio/package.nix b/pkgs/by-name/mo/modelio/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    rm -rf usr/lib/modelio-open-source5.4/jre
> +
> +    mkdir -p $out/opt/modelio $out/bin
> +    cp -r usr/lib/modelio-open-source5.4/* $out/opt/modelio
> +
> +    # Remove upstream's blanket TLS error suppression
> +    substituteInPlace $out/opt/modelio/modelio.ini \
> +      --replace-fail "-Dorg.eclipse.swt.internal.webkitgtk.ignoretlserrors=true" ""

This does not sheet a good light on upstream I must admit.
