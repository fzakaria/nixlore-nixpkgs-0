From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: 5.12.2 -> 5.12.3, apply patch for CVE-2025-53603
Date: Tue, 05 Aug 2025 16:51:16 +0000
Message-ID: <427687.rc2254843168@nixpkgs.nixlore.dev>
In-Reply-To: <427687.rc2250030167@nixpkgs.nixlore.dev>
References: <427687@nixpkgs.nixlore.dev> <427687.rc2250030167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427687#discussion_r2254843168
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
> @@ -25,6 +25,7 @@ clangStdenv.mkDerivation rec {
>  
>    patches = [ ./CVE-2025-53603.patch ];
>  
> +  nativeBuildInputs = lib.optional (libpq != null) [ libpq.pg_config ];

This code is used in the package. I didn't attempt to cleanup the package in this regard.
