From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meteor: 2.7.3 -> 3.4, adopt
Date: Sun, 19 Apr 2026 18:04:36 +0000
Message-ID: <508579.rc3107270582@nixpkgs.nixlore.dev>
In-Reply-To: <508579.patch.20985100c415@nixpkgs.nixlore.dev>
References: <508579@nixpkgs.nixlore.dev> <508579.patch.20985100c415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508579#discussion_r3107270582
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteor/update.sh b/pkgs/by-name/me/meteor/update.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash common-updater-scripts curl nix-update
> +
> +releaseInfo=$(curl https://install.meteor.com)
> +latestVersion=$(echo $releaseInfo | grep -oP 'RELEASE="\K[^"]+')

```suggestion
latestVersion=$(grep <<<"$releaseInfo" -oP 'RELEASE="\K[^"]+')
```
