From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Fri, 18 Sep 2026 05:29:08 +0000
Message-ID: <564332.rc4044063382@nixpkgs.nixlore.dev>
In-Reply-To: <564332.rc4043372166@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev> <564332.rc4043372166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#discussion_r4044063382
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -429,6 +429,9 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>  
>      ./fix-unpack-collabora.patch
> +  ]
> +  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionAtLeast "26.8.999" version) [

I expect to lower 999 to the real version where it is included, I am just not sure what it will be. You are right about older, it will be cleaner to put there the exact version where the patch no longer applies (force-pushed).
