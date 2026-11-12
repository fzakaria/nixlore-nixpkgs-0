From: "dr3adl0rd" <dr3adl0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.79 -> 0.107.80
Date: Thu, 12 Nov 2026 21:23:02 +0000
Message-ID: <585101.c6836312244@nixpkgs.nixlore.dev>
In-Reply-To: <585101@nixpkgs.nixlore.dev>
References: <585101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585101#issuecomment-6836312244
X-GitHub-Login: dr3adl0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's the patch I used to get it building:
> 
> ```diff
> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> index 855fcdfae95c..41f84477b9ec 100644
> --- a/pkgs/by-name/ad/adguardhome/package.nix
> +++ b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,
>    fetchFromGitHub,
>    buildGoModule,
>    buildNpmPackage,
> @@ -43,6 +43,19 @@ buildGoModule (finalAttrs: {
>      "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
>    ];
>  
> +  __darwinAllowLocalNetworking = true;
> +  __structuredAttrs = true;
> +  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin (
> +    let
> +      skippedTests = [
> +        "TestDoQServer"
> +        "TestWeekly_UnmarshalYAML/bad_time_zone"
> +        "TestWeekly_UnmarshalJSON/bad_time_zone"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ]
> +  );
> +
>    passthru = {
>      updateScript = ./update.sh;
>      schema_version = 34;
> ```

Thanks for the investigation, added to the PR.
