From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eden: 0.1.1 -> 0.2.0
Date: Fri, 15 May 2026 15:35:20 +0000
Message-ID: <501957.rc3249281293@nixpkgs.nixlore.dev>
In-Reply-To: <501957.patch.ba82fa2a97e9@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev> <501957.patch.ba82fa2a97e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957#discussion_r3249281293
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -54,52 +52,35 @@ let
> [...]
> +    hash = "sha256-Q/tJP6AHAtW9AXn9G+8dF4oTlKDfNHN4cuTKXtYq0T8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # httplib uses `SameMinorVersion` compatibility for its CMake files which
> +      # makes it reject the nixpkgs version which is newer
> +      name = "revert-httplib-version-specification.patch";

That's... concerning. Gentoo, Debian, and Arch don't have issues with that... does nixpkg's cpp-httplib do weird things here?
