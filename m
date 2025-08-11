From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Mon, 11 Aug 2025 16:10:55 +0000
Message-ID: <431528.c3175651671@nixpkgs.nixlore.dev>
In-Reply-To: <431528@nixpkgs.nixlore.dev>
References: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528#issuecomment-3175651671
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been happening for a while now on nixos-unstable-small:
```
• Updated input 'nixpkgs-unstable':
    'github:nixos/nixpkgs/c2ae88e026f9525daf89587f3cbee584b92b6134?narHash=sha256-erbiH2agUTD0Z30xcVSFcDHzkRvkRXOQ3lb887bcVrs%3D' (2025-08-06)
  → 'github:nixos/nixpkgs/59ca61e5a844a0c35cdc272bc671c5d9b6840741?narHash=sha256-Y2nY1s%2BZS3vkVS72SsEa/zJe%2Bj9JuwLbev4grzcHTA8%3D' (2025-08-11)
```
> what revision of nixpkgs are you using _exactly_ ? The nix-info output in the issue suggests [18b8309](https://github.com/NixOS/nixpkgs/commit/18b83096918e5a6a4ca0a0801cb29c8d7edd9584) but on this revision sane-backends is cached:
> 
> ```
> $  nix-build -A sane-backends
> these 2 paths will be fetched (4.47 MiB download, 22.44 MiB unpacked):
>   /nix/store/8w70x7yipnn9cclpx2vpjh8bj8886qw5-poppler-glib-25.05.0
>   /nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0
> copying path '/nix/store/8w70x7yipnn9cclpx2vpjh8bj8886qw5-poppler-glib-25.05.0' from 'https://cache.nixos.org'...
> copying path '/nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0' from 'https://cache.nixos.org'...
> /nix/store/hc111g7k19hmwz6h8f8gq1wwial51v4i-sane-backends-1.4.0
> ```
> 
> (and I get a different store path than yours)
