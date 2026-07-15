From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 15 Jul 2026 19:30:09 +0000
Message-ID: <537028.rc3590192516@nixpkgs.nixlore.dev>
In-Reply-To: <537028.rc3589913926@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.rc3589913926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3590192516
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -130,6 +130,7 @@ let
>          !stdenv.hostPlatform.isDarwin
>          && !stdenv.hostPlatform.isAndroid
>          && !(stdenv.hostPlatform.useLLVM or false)
> +        && stdenv.targetPlatform.libc != "picolibc"

I think this works?
