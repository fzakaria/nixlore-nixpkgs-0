From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Fri, 13 Mar 2026 08:12:31 +0000
Message-ID: <474772.rc2929718496@nixpkgs.nixlore.dev>
In-Reply-To: <474772.patch.fae35fc77b02@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev> <474772.patch.fae35fc77b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#discussion_r2929718496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -287,7 +289,13 @@ stdenv.mkDerivation (
> [...]
> -            cp "$out/lib/${libraryName}/resources/app/resources/linux/code.png" "$out/share/pixmaps/${iconName}.png"
> +            icon_file="$out/lib/${libraryName}/resources/app/resources/linux/code.png"
> +            cp "$icon_file" "$out/share/pixmaps/${iconName}.png"
> +
> +            # Dynamically determine size of icon and place in appropriate directory
> +            size=$(identify -format "%wx%h" "$icon_file")
> +            mkdir -p "$out/share/icons/hicolor/$size/apps"
> +            cp "$icon_file" "$out/share/icons/hicolor/$size/apps/${iconName}.png"

nit: next time, use `install` instead, so you can get rid of `mkdir` line.
