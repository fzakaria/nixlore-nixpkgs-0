From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Sat, 25 Apr 2026 08:41:44 +0000
Message-ID: <513215.rc3141717859@nixpkgs.nixlore.dev>
In-Reply-To: <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
References: <513215@nixpkgs.nixlore.dev> <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215#discussion_r3141717859
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -61,139 +61,143 @@ in
>        "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
>      ) true;
>  
> -    stdenvNoCC.mkDerivation (
> -      finalAttrs:
> +    lib.warnIf (fetcherVersion == 1 && lib.oldestSupportedReleaseIsAtLeast 2605)
> +      "fetchPnpmDeps: `fetcherVersion = 1` is deprecated and scheduled for removal in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 3` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."

```suggestion
    lib.warnIf (fetcherVersion == 1)
      "fetchPnpmDeps: `fetcherVersion = 1` is deprecated and scheduled for removal in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 3` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
```
