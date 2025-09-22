From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: clean up and improve compatibility with Swift
Date: Mon, 22 Sep 2025 01:02:41 +0000
Message-ID: <445094.rc2366485615@nixpkgs.nixlore.dev>
In-Reply-To: <445094.rc2366472111@nixpkgs.nixlore.dev>
References: <445094@nixpkgs.nixlore.dev> <445094.rc2366472111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445094#discussion_r2366485615
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -66,8 +64,11 @@ self: super: {
> [...]
> -      for header in '${lib.getDev libiconv}/include/'* '${lib.getDev ncurses}/include/'*; do
> +      for header in '${lib.getDev libiconv}/include/'* '${lib.getDev ncurses}/include/'* '${cupsHeaders}/include/'*; do
>          ln -s "$header" "usr/include/$(basename "$header")"
>        done
>      '';
> +
> +  # Exported to allow the headers to pass the requisites check in the stdenv bootstrap.
> +  passthru = (super.passthru or { }) // { cups-headers = cupsHeaders; };

The convention for packages is kebab case, but the convention for variables is camel case. This is an exported package, so I followed the package convention. I could change the variable name, but it would make the diff bigger.
