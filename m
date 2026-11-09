From: "ponfertato" <ponfertato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Mon, 09 Nov 2026 19:04:10 +0000
Message-ID: <574139.rc4516763503@nixpkgs.nixlore.dev>
In-Reply-To: <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4516763503
X-GitHub-Login: ponfertato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic-games-launcher/update.sh b/pkgs/by-name/ep/epic-games-launcher/update.sh
> @@ -0,0 +1,26 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts
> +
> +set -euo pipefail
> +
> +# The public download link always points to the latest build and redirects
> +# to a versioned URL like .../Builds/EGLv2/<version>%2B<build>/Linux/...
> +location=$(curl -sI https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.AppImage \

https://github.com/NixOS/nixpkgs/pull/574139/changes#r4516754018

```json
{
  "errorCode": "errors.com.epicgames.launcher.app_direct_url_not_found",
  "errorMessage": "app direct EpicGamesLauncher-x86_64.AppImage not found or url is empty.",
  "intent": "prod",
  "messageVars": [
    "EpicGamesLauncher-x86_64.AppImage"
  ],
  "numericErrorCode": 30003,
  "originatingService": "launcher-service"
}
```
