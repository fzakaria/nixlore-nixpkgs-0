From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Thu, 09 Oct 2025 22:43:34 +0000
Message-ID: <450455.rc2418108693@nixpkgs.nixlore.dev>
In-Reply-To: <450455.rc2418086076@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.rc2418086076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2418108693
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    cp -a "$resDir" "$out/share/stoat-desktop/resources"
> +    if [ -d "$appDir/locales" ]; then
> +      cp -a "$appDir/locales" "$out/share/stoat-desktop/locales"
> +    fi
> +
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    install -m644 ${
> +      fetchurl {

This correlates to the previous fetchzip I think, the assets folder is a git submodule that isn’t included in the release zip built by Electron Forge, so the icon has to be fetched separately instead of being taken from src
