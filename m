From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cocoon: init module; nixosTests.cocoon: init
Date: Wed, 28 Jan 2026 22:15:48 +0000
Message-ID: <484874.rc2738844601@nixpkgs.nixlore.dev>
In-Reply-To: <484874.rc2738824962@nixpkgs.nixlore.dev>
References: <484874@nixpkgs.nixlore.dev> <484874.rc2738824962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484874#discussion_r2738844601
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocoon/package.nix b/pkgs/by-name/co/cocoon/package.nix
> @@ -23,7 +25,10 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-cNL9H8cXFEiBKwyZcg1AwFUDXzMINi+vjYecyP8KNP0=";
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux { inherit (nixosTests) cocoon; };

i got this from here https://github.com/NixOS/nixpkgs/pull/435404#discussion_r2289361110 but happy to remove it otherwise
