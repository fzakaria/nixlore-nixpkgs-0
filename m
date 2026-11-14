From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix themed cursors on Linux
Date: Sat, 14 Nov 2026 10:03:11 +0000
Message-ID: <587689.rc4572933657@nixpkgs.nixlore.dev>
In-Reply-To: <587689@nixpkgs.nixlore.dev>
References: <587689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587689#discussion_r4572933657
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
> @@ -163,6 +164,15 @@ stdenv.mkDerivation {
>      cp -r ${desktopItem}/share/applications/ $out/share/
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

You could do this in the wrapper using `LD_LIBRARY_PATH`, so it works on non-ELF systems as well.
