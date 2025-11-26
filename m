From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: fix update script
Date: Wed, 26 Nov 2025 10:43:52 +0000
Message-ID: <465041.rc2564482537@nixpkgs.nixlore.dev>
In-Reply-To: <465041.patch.309bbd27b15e@nixpkgs.nixlore.dev>
References: <465041@nixpkgs.nixlore.dev> <465041.patch.309bbd27b15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465041#discussion_r2564482537
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
> @@ -28,8 +28,11 @@ php.buildComposerProject2 (finalAttrs: {
>      updateScript = writeScript "update.sh" ''
>        #!/usr/bin/env nix-shell
>        #!nix-shell -i bash -p nix-update xmlstarlet
> -      set -eu -o pipefail
> -      version=$(curl -k --silent --globoff "https://updates.drupal.org/release-history/drupal/current" | xmlstarlet sel -t -v "project/releases/release[1]/tag")
> +
> +      set -eu -o

`-o` needs a suffix. `pipefail` is gone?
