From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: fix t7703 on zfs
Date: Wed, 29 Apr 2026 10:38:57 +0000
Message-ID: <514701.rc3160305269@nixpkgs.nixlore.dev>
In-Reply-To: <514701.patch.7f4300ca73f9@nixpkgs.nixlore.dev>
References: <514701@nixpkgs.nixlore.dev> <514701.patch.7f4300ca73f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514701#discussion_r3160305269
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -487,8 +487,8 @@ stdenv.mkDerivation (finalAttrs: {
>    preInstallCheck = ''
>      # Some tests break with high concurrency
>      # https://github.com/NixOS/nixpkgs/pull/403237
> -    if ((NIX_BUILD_CORES > 32)); then
> -      NIX_BUILD_CORES=32
> +    if ((NIX_BUILD_CORES > 16)); then
> +      NIX_BUILD_CORES=16

Looks like this is still racy...
