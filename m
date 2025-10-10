From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: fix build
Date: Fri, 10 Oct 2025 23:42:14 +0000
Message-ID: <450785.rc2422274120@nixpkgs.nixlore.dev>
In-Reply-To: <450785.patch.382a7ee7ade5@nixpkgs.nixlore.dev>
References: <450785@nixpkgs.nixlore.dev> <450785.patch.382a7ee7ade5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450785#discussion_r2422274120
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glyr/package.nix b/pkgs/by-name/gl/glyr/package.nix
> @@ -30,6 +33,10 @@ stdenv.mkDerivation rec {
>      curl
>    ];
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Patching `CMakeLists.txt` is preferable, see #445447, though the package is unmaintained upstream so maybe it's not that important.
