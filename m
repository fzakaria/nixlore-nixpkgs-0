From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Mon, 22 Sep 2025 01:25:17 +0000
Message-ID: <445085.rc2366499601@nixpkgs.nixlore.dev>
In-Reply-To: <445085.rc2366484032@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.rc2366484032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366499601
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ${jdkWithFX}/lib/openjdk/bin/jar xf $src jet.png
> +    install -Dm444 jet.png $out/share/icons/hicolor/48x48/jet.png
> +    install -Dm444 jet.png $out/share/icons/hicolor/128x128/jet.png
> +
> +    install -Dm444 $src $out/share/java/JetUML-${finalAttrs.version}.jar

Just want to make sure if my approach is correct here:
- So I add `imagemagick` in `nativeBuildInputes`
- Then directly covert the extracted original image to the corresponding size in the `installPhase` by directly calling the `magick` command (e.g. `magick jet.png -resize 48x48 jet48.png`)
- Then `install` it in the icons folder (e.g. `install -Dm444 jet48.png $out/share/icons/hicolor/48x48/jet.png`)

It built successfully. Let me know if this is good or there is another method. Thanks!
