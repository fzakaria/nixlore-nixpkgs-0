From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Tue, 22 Jul 2025 06:38:34 +0000
Message-ID: <427032.rc2221378960@nixpkgs.nixlore.dev>
In-Reply-To: <427032.patch.ee44c1638e54@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.patch.ee44c1638e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2221378960
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
> @@ -90,6 +90,10 @@ stdenv.mkDerivation {
>        cp -r doc/html "$out/share/doc/libftdi1/"
>      '';
>  
> +  preFixup = ''
> +    substituteInPlace $out/lib/pkgconfig/libftdi1.pc --replace-fail "libdir=${placeholder "out"}/${placeholder "out"}/lib" "libdir=${placeholder "out"}/lib"
> +  '';
> +

This is can be fixed upstream.
