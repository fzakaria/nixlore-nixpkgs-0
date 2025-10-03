From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `libcxxhardeningfast` & `libcxxhardeningextensive` hardening flags
Date: Fri, 03 Oct 2025 23:02:39 +0000
Message-ID: <442945.rc2403536069@nixpkgs.nixlore.dev>
In-Reply-To: <442945.patch.422942c3a6a0@nixpkgs.nixlore.dev>
References: <442945@nixpkgs.nixlore.dev> <442945.patch.422942c3a6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442945#discussion_r2403536069
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -114,11 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
>      llvm
> -    libxml2
>      openssl
>      xar
>    ];
>  
> +  hardeningDisable = [ "libcxxhardeningfast" ];

`// ld built with this fails to link glib's gio on x86_64 darwin`
