From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: let configure auto-detect in-process agent support
Date: Mon, 30 Mar 2026 08:47:19 +0000
Message-ID: <504872.rc3008398208@nixpkgs.nixlore.dev>
In-Reply-To: <504872.patch.ec566ebdc02f@nixpkgs.nixlore.dev>
References: <504872@nixpkgs.nixlore.dev> <504872.patch.ec566ebdc02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504872#discussion_r3008398208
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
> @@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (withFeature enableDebuginfod "debuginfod")
>      (enableFeature (!stdenv.hostPlatform.isMusl) "nls")
>      (enableFeature (
> -      !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isLoongArch64
> +      !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isLoongArch64 && !stdenv.hostPlatform.isRiscV
>      ) "inprocess-agent")
>    ]

This should probably just be `optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"`. The option already defaulted to being disabled when not supported, and should just not be specified here.

Evidently broken by #470156 while cargo culting `lib.enableFeature`
