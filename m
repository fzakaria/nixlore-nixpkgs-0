From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: adjust updateScript & ofborg builds
Date: Wed, 13 Aug 2025 13:58:12 +0000
Message-ID: <433303.rc2273571618@nixpkgs.nixlore.dev>
In-Reply-To: <433303.rc2273559555@nixpkgs.nixlore.dev>
References: <433303@nixpkgs.nixlore.dev> <433303.rc2273559555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433303#discussion_r2273571618
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
> @@ -122,26 +126,36 @@ buildGoModule (finalAttrs: {
> [...]
>    passthru = {
> -    tests = {
> -      nixos = nixosTests.netbird;
> -      withUI = netbird-ui;
> -    };
> +    tests =
> +      { }
> +      // lib.attrsets.optionalAttrs (componentName == "client") {

pushed this update, was just formatted differently
