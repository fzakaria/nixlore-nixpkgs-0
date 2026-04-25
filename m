From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.13.0 -> 4.14.1
Date: Sat, 25 Apr 2026 16:14:05 +0000
Message-ID: <512685.c4320032839@nixpkgs.nixlore.dev>
In-Reply-To: <512685@nixpkgs.nixlore.dev>
References: <512685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512685#issuecomment-4320032839
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Culprit seems to be https://github.com/yarnpkg/berry/pull/7089
```sh
nix-build -E '
  let
    pkgs = import (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/cba0a1972cfdc67cca29e690f578b1999613f0cb.tar.gz";
      sha256 = "05d0p4chd9vanqrwap94vx79y9hyqnira2a4j13nw2f6wkr9r5n7";
    }) {};
  in
    pkgs.prettier.override {
      yarn-berry = pkgs.yarn-berry.overrideAttrs (old: {
        src = pkgs.fetchFromGitHub {
          owner = "yarnpkg";
          repo = "berry";
          rev = "487d1e62824d37624857002a753f4a27d9e90b7d";
          hash = "sha256-8CdAEbKKGZ/OWRPjSNYpWmiFLJVAFALNkGx7U5GlogM=";
        };
      });
    }
  '
```
https://github.com/user-attachments/assets/5c37287b-c827-4635-b101-d748d2fa4f13
