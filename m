From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 08:43:49 +0000
Message-ID: <458083.rc2745233228@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745233228
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +
> +    cd ${buildDir}
> +  ''
> +  # macOS: The build creates tuxguitar-VERSION-macosx-swt-cocoa.app directly
> +  # This directory name already ends with .app and IS the app bundle
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications
> +    cp -r target/tuxguitar-*-macosx-swt-cocoa.app $out/Applications/TuxGuitar.app

Nit: Do you think the `${tuxguitar.version}` could be used here? You are already using `rec` in `maven.buildMavenPackage rec {`:


```suggestion
    cp -r target/tuxguitar-${version}-macosx-swt-cocoa.app $out/Applications/TuxGuitar.app
```
