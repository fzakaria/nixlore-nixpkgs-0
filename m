From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sat, 31 Oct 2026 21:27:47 +0000
Message-ID: <581545.rc4433361956@nixpkgs.nixlore.dev>
In-Reply-To: <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev> <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#discussion_r4433361956
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -25,36 +41,69 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  '';
> +
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
> -    (lib.cmakeBool "DISABLE_GO" true)
> -    (lib.cmakeBool "DISABLE_PERL" true)
>      (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
> +    (lib.cmakeBool "ENABLE_DIST_PKG" true)

I'm not entirely sure if we should also default to true here for the unprefixed version.
I don't know how much explodes if we do.
