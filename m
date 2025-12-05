From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkate: remove extra slash from src.domain
Date: Fri, 05 Dec 2025 20:30:34 +0000
Message-ID: <468212.c3618507375@nixpkgs.nixlore.dev>
In-Reply-To: <468212@nixpkgs.nixlore.dev>
References: <468212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468212#issuecomment-3618507375
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be reproduced with 

'''
nix build --expr 'let nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/b411e36dc5a654b03d2836f8838bb8acf68024b0"; in
    let
      pkgs = import nixpkgs {
        localSystem = "x86_64-linux";
        config = {
          config.fetchedSourceNameDefault = "full";
        };
      };
    in
    pkgs.libkate
    ' --rebuild  --substituters ""
'''

If you haven't already fetched the source. If you have (by changing the domain attribute in an overlay), you'll need to GC the path first.
