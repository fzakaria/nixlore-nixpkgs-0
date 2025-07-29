From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 10:31:16 +0000
Message-ID: <429268.c3131809768@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3131809768
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that although libsoup-2.74.3 is not explicit dependency of the darktable, its other buildinput [osm-gps-map](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/os/osm-gps-map/package.nix#L53) is depend on libsoup_2_4 (libsoup-2.74.3)
```
> nix why-depends /nix/store/d94lg51664s96qlkfdqvgx0d4nfk08bc-darktable-5.2.0 .#libsoup --impure
/nix/store/d94lg51664s96qlkfdqvgx0d4nfk08bc-darktable-5.2.0
└───/nix/store/qgbhnj3v875c6kfwhd92h7z1r2hzn413-osm-gps-map-1.2.0
    └───/nix/store/vrq92jazn0aal27srbss67nm57qhw4jp-libsoup-2.74.3
```
