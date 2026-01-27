From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 27 Jan 2026 12:06:08 +0000
Message-ID: <479368.rc2731699900@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2731216038@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2731216038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2731699900
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/update.sh b/pkgs/by-name/hy/hytale-launcher/update.sh
> @@ -0,0 +1,45 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p bash curl cacert jq nix nix-prefetch common-updater-scripts

> I think the main problem is the script is impure. I am not too sure about the policy of impurity in nixpkgs, but I would assume it's a dead against no.

@Eveeifyeve  Does it not work for you or can you expand on the script being impure?

Impure nix shells are not exactly like impure derivations, they allow network or file access for example. The purity for nix shells means that other environment variables like PATH do not affect the execution of the script (if I understand correctly).
