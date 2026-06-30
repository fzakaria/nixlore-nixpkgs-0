From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 16:10:46 +0000
Message-ID: <537075.rc3500207145@nixpkgs.nixlore.dev>
In-Reply-To: <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev> <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#discussion_r3500207145
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
> @@ -16,32 +18,22 @@
> [...]
>      "out"
>      "dev"
>      "devdoc"
>    ];
>  
>    propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
> -  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;
> +  buildInputs = [ autoconf automake zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;

Nit: these two new should surely be in `nativeBuildInputs` instead.
