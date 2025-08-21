From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Thu, 21 Aug 2025 10:57:32 +0000
Message-ID: <434890.rc2290675181@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2290675181
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -99,6 +99,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # preBuild step uses the nix wrapped CC which doesn't support
> +  # multiple targets including wasm32-unknown-unknown. These are taken
> +  # from the following issue discussion in the rust ring crate:
> +  # https://github.com/briansmith/ring/discussions/2581#discussioncomment-14096969
> +  env =
> +    let
> +      inherit (llvmPackages) clang-unwrapped;
> +      major-version = builtins.head (builtins.splitVersion clang-unwrapped.version);

```
nix-repl> lib.versions.major "12.3.4"
"12"
```
