From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneanime: 1.4.1 -> 1.4.3
Date: Sat, 08 Nov 2025 12:04:58 +0000
Message-ID: <450646.rc2506876841@nixpkgs.nixlore.dev>
In-Reply-To: <450646.rc2506874631@nixpkgs.nixlore.dev>
References: <450646@nixpkgs.nixlore.dev> <450646.rc2506874631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450646#discussion_r2506876841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
> @@ -134,60 +125,58 @@ flutter329.buildFlutterApplication rec {
> [...]
> -    substituteInPlace lib/pages/init_page.dart \
> -      --replace-fail "lib/opencc.so" "${libopencc}/lib/libopencc.so"
> -  '';
> -
>    postInstall = ''
> -    ln -snf ${mpv}/lib/libmpv.so.2 $out/app/oneanime/lib/libmpv.so.2
> -    install -Dm0644 assets/images/logo/logo_android_2.png  $out/share/pixmaps/oneanime.png
> +    ln --symbolic --no-dereference --force ${mpv-unwrapped}/lib/libmpv.so.2 $out/app/oneanime/lib/libmpv.so.2

Thank you, I will remember that.
