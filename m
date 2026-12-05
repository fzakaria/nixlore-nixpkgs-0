From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.7.5 -> 1.0.4
Date: Sat, 05 Dec 2026 22:29:41 +0000
Message-ID: <572351.rc4813729417@nixpkgs.nixlore.dev>
In-Reply-To: <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
References: <572351@nixpkgs.nixlore.dev> <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572351#discussion_r4813729417
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -1,60 +1,147 @@
> [...]
> +        install -m 444 -D extra/macos/icons/Browsers.icns $app/Contents/Resources/Browsers.icns
> +        cp -r resources/i18n resources/icons resources/repository $app/Contents/Resources
> +
> +        mv $out/bin/browsers $app/Contents/MacOS/Browsers
> +        ln -s $app/Contents/MacOS/Browsers $out/bin/browsers
> +      ''
> +    else
> +      throw "Unsupported platform ${stdenv.hostPlatform.system}";

Platform support is already handled by meta.platforms, preferably just set this to an empty string and remove the throw
