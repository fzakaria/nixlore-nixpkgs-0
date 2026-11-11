From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:48:45 +0000
Message-ID: <586342.rc4542554621@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542554621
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

```suggestion
	install -Dm644 support/veusz.desktop "$out/share/applications/Veusz.desktop"
	install -Dm644 icons/veusz.svg -t "$out/share/icons/hicolor/scalable/apps"
	install -Dm644 support/veusz.xml -t "$out/share/mime/packages"
	install -Dm644 support/veusz.appdata.xml "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml"
```
