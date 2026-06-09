From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Tue, 09 Jun 2026 12:00:02 +0000
Message-ID: <508042.rc3380393132@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3096857067@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3096857067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3380393132
X-GitHub-Login: MattSturgeon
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


> I didn't create an issue upstream because i don't think it is under active development anymore as it is considered feature complete

We need to consider https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package here, in particular:

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

I think it is _reasonable_ to still include "finished" software, so long as we've weighed up the security risks of potentially pulling in outdated/unmaintained code and/or dependencies.

In this case we are using Nixpkgs' openjdk11, glib-networking, gtk3, etc. But we probably still get some dependencies from upstream's maven build, which may be obscured by the fact we re-package their pre-compiled binaries.
