From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.systems: add ARM64EC MinGW and i686 LLVM MinGW
Date: Fri, 04 Dec 2026 17:55:21 +0000
Message-ID: <597544.rc4803665551@nixpkgs.nixlore.dev>
In-Reply-To: <597544.patch.9fae773f351b@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev> <597544.patch.9fae773f351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544#discussion_r4803665551
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -914,9 +914,14 @@ stdenvNoCC.mkDerivation {
>            !isFlang
>            && enable_fp
>            && (
> -            targetPlatform.isx86_64
> -            || targetPlatform.isAarch64
> -            || (targetPlatform.isRiscV && (!isGNU || versionAtLeast ccVersion "15.1"))
> +            # -mno-omit-leaf-frame-pointer causes Clang to crash when generating SEH unwind info.
> +            # See: https://github.com/llvm/llvm-project/issues/149547

Non-blocking: Consider doing a patch up to llvm to fix this issue.
