From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mas: 6.0.1 -> 7.0.0
Date: Thu, 11 Jun 2026 04:16:06 +0000
Message-ID: <530592.rc3393220109@nixpkgs.nixlore.dev>
In-Reply-To: <530592.patch.a796ec392dc5@nixpkgs.nixlore.dev>
References: <530592@nixpkgs.nixlore.dev> <530592.patch.a796ec392dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530592#discussion_r3393220109
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -58,6 +60,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook preInstall
>  
>      installBin usr/local/opt/mas/bin/mas
> +    install -D --mode=755 usr/local/opt/mas/libexec/bin/mas "$out/libexec/bin/mas"

Using `install -D --mode=755` relies on GNU `install` extensions (`-D` and `--mode`) and is less consistent with common Nixpkgs patterns. To reduce toolchain assumptions and keep style consistent, prefer creating the directory and using `install -m755`, or use the common `install -Dm755` form if GNU `install` is guaranteed in this build environment.
