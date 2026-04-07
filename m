From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 2.9.0 -> 3.0.0
Date: Tue, 07 Apr 2026 17:08:08 +0000
Message-ID: <507550.rc3046671114@nixpkgs.nixlore.dev>
In-Reply-To: <507550.rc3045318771@nixpkgs.nixlore.dev>
References: <507550@nixpkgs.nixlore.dev> <507550.rc3045318771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507550#discussion_r3046671114
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -2,67 +2,52 @@
> [...]
> -  '';
> +    echo "${finalAttrs.version}-nix" > apps/draupnir/version.txt
>  
> -  postBuild = ''
> -    yarn --offline run copy-assets
> +    # we already set the version
> +    substituteInPlace apps/draupnir/package.json \
> +      --replace-fail " && npm run describe-version && npm run describe-branch" ""

Done
