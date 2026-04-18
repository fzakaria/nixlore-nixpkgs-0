From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Sat, 18 Apr 2026 10:12:49 +0000
Message-ID: <510674.rc3104989248@nixpkgs.nixlore.dev>
In-Reply-To: <510674.patch.6534ba3f79b4@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev> <510674.patch.6534ba3f79b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#discussion_r3104989248
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -403,6 +404,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ optionals stdenv.hostPlatform.isDarwin [
>      zlib
>    ]
> +  # Use jemalloc-sys provided by nixpkgs since the crate fails to build as some of our build
> +  # flags are messing up the build on x86_64-darwin. This can probably be removed once
> +  # the crate includes the reversed order of build flags in a new version which were causing
> +  # the issue.
> +  ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) rust-jemalloc-sys

This should be unconditionally included, and the comment should not state that it should be removed. There are other problems with letting it build its own jemalloc, e.g. page size compatibility issues on aarch64-linux.
