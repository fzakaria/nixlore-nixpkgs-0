From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluesky-pds: 0.4.158 -> 0.4.169; misc changes
Date: Wed, 20 Aug 2025 21:37:30 +0000
Message-ID: <435404.rc2289361110@nixpkgs.nixlore.dev>
In-Reply-To: <435404.patch.e4ca8fe76da4@nixpkgs.nixlore.dev>
References: <435404@nixpkgs.nixlore.dev> <435404.patch.e4ca8fe76da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435404#discussion_r2289361110
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
> @@ -80,8 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.tests = {
> -    inherit (nixosTests) pds;
> +  passthru = {
> +    tests = { inherit (nixosTests) bluesky-pds; };

```suggestion
    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit (nixosTests) bluesky-pds; };
```

This prevents OfBorg from always attempting to build this on Darwin
