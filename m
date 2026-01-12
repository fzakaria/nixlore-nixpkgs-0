From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 20:34:28 +0000
Message-ID: <479126.rc2683825485@nixpkgs.nixlore.dev>
In-Reply-To: <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2683825485
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -159,14 +157,14 @@ stdenv.mkDerivation rec {
> [...]
>        --replace-fail "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
>  
> -    for directory in ''$${primaryBinary}/Icon/*; do
> +    for directory in ''$${binaryPackage}/Icon/*; do
>        size=$(basename $directory)
>        mkdir -p "$out/share/icons/hicolor/$size/apps"
> -      ln -s ''$${primaryBinary}/Icon/$size/* $out/share/icons/hicolor/$size/apps
> +      ln -s ''$${binaryPackage}/Icon/$size/* $out/share/icons/hicolor/$size/apps

Shouldn't these also become single `$`?
