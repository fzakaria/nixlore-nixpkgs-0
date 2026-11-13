From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Fri, 13 Nov 2026 10:22:57 +0000
Message-ID: <587532.rc4562147057@nixpkgs.nixlore.dev>
In-Reply-To: <587532.patch.5d946d83518f@nixpkgs.nixlore.dev>
References: <587532@nixpkgs.nixlore.dev> <587532.patch.5d946d83518f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532#discussion_r4562147057
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -79,9 +97,9 @@ let
>  
>        outputHash =
>          if stdenv.hostPlatform.isLinux then
> -          "sha256-UOF9owEBSuVKX/hBhef7Wr4ymlNgTL21BiVBr+9a8Zo="
> +          "sha256-0CWBsiROlt+gxw3NPIR73FQTzn2ku/2ET/bOwP1+XMg="

This hash also applies when `installOs` is `"*"` above: a cross build installs the 4.15 GiB `--os=*` tree but validates it against this `--os=linux` hash. `pkgsCross.aarch64-multiplatform.opencode` fails with a fixed-output hash mismatch. Either drop the cross branch, or use the old `UOF9...` hash when `installOs` is `"*"`.
