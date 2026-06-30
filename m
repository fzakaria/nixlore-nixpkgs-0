From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 16:02:32 +0000
Message-ID: <537075.rc3500155278@nixpkgs.nixlore.dev>
In-Reply-To: <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev> <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#discussion_r3500155278
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -598,8 +598,11 @@ with pkgs;
>              inherit perl;
>            };
>            libssh2 = buildPackages.libssh2.override {
> +            autoconf = autoconf.override { fetchurl = stdenv.fetchurlBoot; };
> +            automake = automake.override { fetchurl = stdenv.fetchurlBoot; };
> +            curl = curl.override { fetchurl = stdenv.fetchurlBoot; };

This shouldn't be required, as the curl here isn't used in the build of libssh2, only as a test to see whether something that depends on libssh2 correctly builds.

Edit: specifically only the curl override, in case it wasn't clear with the UI
