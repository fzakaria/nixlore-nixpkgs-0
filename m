From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: improve accuracy of moveToOutput
Date: Fri, 25 Jul 2025 16:04:11 +0000
Message-ID: <428317.rc2231514431@nixpkgs.nixlore.dev>
In-Reply-To: <428317.rc2231407569@nixpkgs.nixlore.dev>
References: <428317@nixpkgs.nixlore.dev> <428317.rc2231407569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428317#discussion_r2231514431
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -157,8 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
>          ]
>          ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform ucx) [
>            "shmem"
> -        ]
> -        ++ lib.optionals stdenv.hostPlatform.isLinux [

This is a fixup for my previous PR: https://github.com/NixOS/nixpkgs/pull/427890.
I intended to say that /bin/osh{cc,c++,cxx} is available only when UCX is present, and I did not mean to be misleading.
Perhaps in the future, we’ll have a `moveToOutput --move-fail` syntax, similar to `substituteInPlace --replace-fail`, so that redundant moveToOutput calls will cause a failure without this fixup.
