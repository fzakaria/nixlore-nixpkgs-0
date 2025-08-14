From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: drop alias
Date: Thu, 14 Aug 2025 10:16:40 +0000
Message-ID: <433617.rc2276206852@nixpkgs.nixlore.dev>
In-Reply-To: <433617.patch.e5f5e4064233@nixpkgs.nixlore.dev>
References: <433617@nixpkgs.nixlore.dev> <433617.patch.e5f5e4064233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433617#discussion_r2276206852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nurl/package.nix b/pkgs/by-name/nu/nurl/package.nix
> @@ -36,7 +36,10 @@ rustPlatform.buildRustPackage rec {
>          lib.makeBinPath [
>            gitMinimal
>            mercurial
> -          nixForLinking
> +          # This was migrated from `nixForLinking` also it doesn't actually link?
> +          # Just pinning it to stable nix in case there is some cli incompatibility
> +          # with other nix versions.
> +          nixVersions.stable

Looking through the code a bit, I think this would only be problematic with Nix 2.3, because of `--extra-experimental-features nix-command` (that was not a thing back then, right?). Since Nix 2.3 is removed, I'd say it should be fine to use `nix` instead of `nixVersions`.

Nix 2.3 would also be problematic because of https://github.com/nix-community/nurl/blob/3a3ba7f0d14d92e1266395d826c6e229797d0044/src/prefetch.rs#L59 (submodules). According to the changes in #433101, these were introduced in Nix 2.4.
