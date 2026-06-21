From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 13:19:31 +0000
Message-ID: <533592.rc3448476155@nixpkgs.nixlore.dev>
In-Reply-To: <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev> <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#discussion_r3448476155
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -1,100 +1,116 @@
> [...]
> +  sdl3-ttf,
> +
> +  # nativeInstallCheckInputs
> +  versionCheckHook,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {

`clangStdenv` is just an alias for `llvmPackages.stdenv`. Also, using `stdenvNoCC` doesn't really help anything if you're just using it for platform checks. So I recommend having one `stdenv` alias, and using it everywhere.

```suggestion
let
  # We try to use the clang stdenv during the build, however, the nixpkgs rust tooling currently
  # doesn't really have a clean way of completely overriding the used CC/CXX compiler, so it still uses GCC in some places
  # e.g. we have to disable -flto=thin because it's clang-only, but it's trying to pass it to GCC
  inherit (llvmPackages) stdenv;
in
rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
```
