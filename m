From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brlaser
Date: Tue, 07 Oct 2025 19:16:45 +0000
Message-ID: <449475.c3378368600@nixpkgs.nixlore.dev>
In-Reply-To: <449475@nixpkgs.nixlore.dev>
References: <449475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449475#issuecomment-3378368600
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround, based on https://github.com/NixOS/nixpkgs/issues/449449#issuecomment-3376429824 : 
```nix
  nixpkgs.overlays = [
    (final: prev: {
      brlaser = prev.brlaser.overrideAttrs (oldAttrs: {
        postPatch = ''
          substituteInPlace CMakeLists.txt --replace-fail \
            'cmake_minimum_required(VERSION 3.1)' \
            'cmake_minimum_required(VERSION 4.0)'
        '';
      });
    })
  ];
```
