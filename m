From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Fri, 18 Sep 2026 06:02:45 +0000
Message-ID: <564332.rc4044219083@nixpkgs.nixlore.dev>
In-Reply-To: <564332.rc4043372166@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev> <564332.rc4043372166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#discussion_r4044219083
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

I want each diff region to be of the size it's worth; this diff adds a few lines for a version-gated patch, next diff will just replace a few characters to update the version bound when we know a better estimate.

(The readability argument for the comment would be stronger if «figure out the conditional skipping of the tests» were not a part of substatial not accidental barrier of entry to touching the version)
