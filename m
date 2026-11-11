From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:50:12 +0000
Message-ID: <586342.rc4542568852@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542554621@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542554621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542568852
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -33,33 +43,44 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      "$out/share/icons/hicolor/scalable/apps/veusz.svg"
> +    install -Dm444 support/veusz.xml \
> +      "$out/share/mime/packages/veusz.xml"
> +    install -Dm444 support/veusz.appdata.xml \
> +      "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml"
> +    substituteInPlace "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml" \
> +      --replace-fail '<launchable type="desktop-id">Veusz.desktop</launchable>' \
> +      '<launchable type="desktop-id">veusz.desktop</launchable>'

Accompanying my other suggestions, `subtituteInPlace` is now obsolete and other entries can be simplify. (Also added the `.desktop` install)
