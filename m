From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Mon, 22 Sep 2025 00:59:53 +0000
Message-ID: <445085.rc2366484032@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366484032
X-GitHub-Login: ghost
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

Convert size using imagemagick
