From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-ide: add darwin support
Date: Wed, 18 Nov 2026 13:47:38 +0000
Message-ID: <573664.rc4614974814@nixpkgs.nixlore.dev>
In-Reply-To: <573664.patch.87f9cf0553ae@nixpkgs.nixlore.dev>
References: <573664@nixpkgs.nixlore.dev> <573664.patch.87f9cf0553ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573664#discussion_r4614974814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/update.sh b/pkgs/by-name/ar/arduino-ide/update.sh
> @@ -0,0 +1,30 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq nix common-updater-scripts
> +set -euo pipefail
> +
> +nix() { command nix --extra-experimental-features nix-command "$@"; }
> +
> +new_version="$(curl -s "https://api.github.com/repos/arduino/arduino-ide/releases/latest" | jq -r '.tag_name')"

We want to optional take a GITHUB_TOKEN here
