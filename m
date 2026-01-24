From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: use executable extension when set
Date: Sat, 24 Jan 2026 18:02:27 +0000
Message-ID: <479741.rc2724449509@nixpkgs.nixlore.dev>
In-Reply-To: <479741.patch.df12a53d55b9@nixpkgs.nixlore.dev>
References: <479741@nixpkgs.nixlore.dev> <479741.patch.df12a53d55b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479741#discussion_r2724449509
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -257,17 +258,17 @@ stdenvNoCC.mkDerivation {
> [...]
> +    if [ -e ''${ld:-$ldPath/${targetPrefix}ld}${exeSuffix} ]; then
> +      wrap ${targetPrefix}ld ${./ld-wrapper.sh} ''${ld:-$ldPath/${targetPrefix}ld}${exeSuffix}
>      fi
>  
> -    for variant in $ldPath/${targetPrefix}ld.*; do
> -      basename=$(basename "$variant")
> +    for variant in $ldPath/${targetPrefix}ld.*${exeSuffix}; do
> +      basename=$(basename "${if exeSuffix != "" then "\${variant%${exeSuffix}}" else "$variant"}")

This one took me a second, but then I understood it.
