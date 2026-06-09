From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Tue, 09 Jun 2026 16:18:36 +0000
Message-ID: <508042.rc3382198125@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3096857067@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3096857067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3382198125
X-GitHub-Login: gamebeaker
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

My argument is that this application isn't security-critical and isn't used as a dependency for other programs. So even if it has a security problem it would stay contained to this one package.
