From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: adjust updateScript & ofborg builds
Date: Wed, 13 Aug 2025 13:54:19 +0000
Message-ID: <433303.rc2273559555@nixpkgs.nixlore.dev>
In-Reply-To: <433303.patch.11a309f03519@nixpkgs.nixlore.dev>
References: <433303@nixpkgs.nixlore.dev> <433303.patch.11a309f03519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433303#discussion_r2273559555
X-GitHub-Login: SuperSandro2000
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

```suggestion
      lib.attrsets.optionalAttrs (componentName == "client") {
```
optionalAttrs returns { } when the condition is false
