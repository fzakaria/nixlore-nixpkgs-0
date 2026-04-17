From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Fri, 17 Apr 2026 08:27:32 +0000
Message-ID: <508042.rc3098858321@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3096857067@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3096857067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3098858321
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

Yes.
I didn't create an issue upstream because i don't think it is under active development anymore as it is considered feature complete e.g. it is compliant with the different Standards. ([Supported Standards](https://github.com/ModelioOpenSource/Modelio?tab=readme-ov-file#supported-standards))
I still think it is a good addition even if it is no longer updated.
