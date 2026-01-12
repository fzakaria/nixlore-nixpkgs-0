From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 19:17:15 +0000
Message-ID: <479126.rc2683561503@nixpkgs.nixlore.dev>
In-Reply-To: <479126.rc2683509616@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.rc2683509616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2683561503
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -144,16 +144,14 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper
>    ];
>  
>    installPhase = ''
>      runHook preInstall
>      mkdir -p "$out/bin"
> -    makeWrapper "''$${primaryBinary}/${primaryBinary}" "$out/bin/${primaryBinary}"
> +    makeWrapper "${binaryPackage}/${primaryBinary}" "$out/bin/${primaryBinary}"

I guess `primaryBinary` used to be the name of a bash variable that was referenced at build time
