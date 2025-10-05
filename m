From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyocr: disable cuneiform support, cuneiform: fix CMake 4 build and soft-deprecate
Date: Sun, 05 Oct 2025 20:20:21 +0000
Message-ID: <448868.rc2404650014@nixpkgs.nixlore.dev>
In-Reply-To: <448868.patch.e58353399bcb@nixpkgs.nixlore.dev>
References: <448868@nixpkgs.nixlore.dev> <448868.patch.e58353399bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448868#discussion_r2404650014
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuneiform/package.nix b/pkgs/by-name/cu/cuneiform/package.nix
> @@ -7,6 +7,7 @@
>    testers,
>  }:
>  
> +# Deprecated: unmaintained, no consumers in nixpkgs as of 2025-10-05, and doesn't compile with gcc 15.
>  stdenv.mkDerivation (finalAttrs: {

ift he issue is just gcc15 then you can fix cuneiform by replacing stdenv by gcc14Stdenv.

You can still make cuneiform disabled by default, it's a good thing to eventually remove it.
