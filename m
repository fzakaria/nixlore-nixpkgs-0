From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19, fix build for python3.13
Date: Sat, 16 Aug 2025 13:35:40 +0000
Message-ID: <427826.c3193673973@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826#issuecomment-3193673973
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I have this at the top of my configuration.nix:
> 
> ```nix
> pkgsSzuru = import (builtins.fetchTarball {
>     url = "https://github.com/RatCornu/nixpkgs/archive/f07a87c1e56a3b83f65fb5f1a70d038130ee270c.tar.gz";
>   }) {};
> ```
> 
> and then this in services:
> 
> ```nix
> szurubooru = {
>     enable = true;
>     server = {
>       package = pkgsSzuru.szurubooru.server;
>       settings = {
>         name = "My Image Board";
>         domain = "my-domain.example";
>         secretFile = "${privateDir}/szuru/secret";
>       };
>       port = 9200;
>     };
>     database = {
>       user = "szurubooru";
>       port = 5432;
>       name = "szuru";
>       host = "localhost";
>       passwordFile = "${privateDir}/szuru/dbpass";
>     };
>     client = {
>       package = pkgsSzuru.szurubooru.client;
>     };
>   };
> ```
> 
> then in services.nginx:
> 
> ```nix
> "my-domain.example" = {
>         # http3 = true;
>         forceSSL = true;
>         # # enableACME = true;
>         useACMEHost = "theacmehost"
>         serverAliases = [];
>         extraConfig = ''
>         '';
>         listenAddresses = [
>           "[::1]"
>           "[${localIPv6}]"
>           "[${globalIPv6}]"
>           "[::]"
>         ];
>         locations = {
>           "/api/" = {
>             proxyPass = "http://localhost:9200/";
>           };
>           "/data/" = {
>             root = "/var/lib/szurubooru";
>           };
>           "/" = {
>             root = pkgs.szurubooru.client;
>             tryFiles = "$uri /index.htm";
>           };
>         };
>       };
> ```
> 
> and finally in security I added the domain into `extraDomainNames` in `security.acme.certs.theacmehost` Have I done anything wrong?

Oh okay it's normal you have the problem: you're only changing the version of the package, but the NixOS module I wrote some monthes ago uses a different version of python (the package uses 3.13 and the module 3.12), which causes the error. The easiest fix (if you do not pin your own nixpkgs) is to override the systemd service to use the patched version of it (the one of this PR)
