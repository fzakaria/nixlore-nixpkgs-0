From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Sat, 08 Nov 2025 00:53:08 +0000
Message-ID: <447898.rc2505926701@nixpkgs.nixlore.dev>
In-Reply-To: <447898.r3436981812@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev> <447898.r3436981812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2505926701
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0/default.nix b/pkgs/development/interpreters/guile/3.0/default.nix

libxcrypt is only present on linux
```nix
  postInstall = ''
    substituteInPlace "$out/lib/pkgconfig/"*.pc \
      --replace-fail "-lunistring" "-L${libunistring}/lib -lunistring" \
      --replace-fail "includedir=$out" "includedir=$dev"

    sed -i "$out/lib/pkgconfig/"*.pc    \
        -e "s|^Cflags:\(.*\)$|Cflags: -I${libunistring.dev}/include \1|g ;"
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    substituteInPlace "$out/lib/pkgconfig/"*.pc \
      --replace-fail "-lcrypt" "-L${libxcrypt}/lib -lcrypt"
  '';
```
