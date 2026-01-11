From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Sun, 11 Jan 2026 00:13:53 +0000
Message-ID: <474644.rc2679108550@nixpkgs.nixlore.dev>
In-Reply-To: <474644.rc2678806922@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev> <474644.rc2678806922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#discussion_r2679108550
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -63,62 +67,76 @@ stdenv.mkDerivation (
> [...]
> +      mkdir -p "$out/Applications"
> +      mv dist/mac*/Element.app "$out/Applications"
> +
> +      # resources
> +      ln -s '${element-web}' "$out/Applications/Element.app/Contents/Resources/webapp"
> +
> +      wrapProgram "$out/Applications/Element.app/Contents/MacOS/Element"
> +

Added `commandLineArgs`.
