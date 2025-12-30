From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: 2.2.5 -> 2.3.2
Date: Tue, 30 Dec 2025 22:29:03 +0000
Message-ID: <474202.rc2654047274@nixpkgs.nixlore.dev>
In-Reply-To: <474202.rc2653573022@nixpkgs.nixlore.dev>
References: <474202@nixpkgs.nixlore.dev> <474202.rc2653573022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474202#discussion_r2654047274
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_PREFIX=/"
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DINSTALL_UTILS=ON"
> +    # bin/ tools only get installed with enabled tests
> +    "-DBUILD_TESTING=ON"

Sounds good. Switched to `"-DINSTALL_UTILS=OFF"` and dropped `bin` output.
