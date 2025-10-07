From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fw-ectool
Date: Tue, 07 Oct 2025 11:15:03 +0000
Message-ID: <449449.c3376429824@nixpkgs.nixlore.dev>
In-Reply-To: <449449@nixpkgs.nixlore.dev>
References: <449449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449449#issuecomment-3376429824
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overlay will fix the issue:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      fw-ectool = prev.fw-ectool.overrideAttrs (oldAttrs: {
        postPatch = ''
          substituteInPlace CMakeLists.txt --replace-fail \
            'cmake_minimum_required(VERSION 3.1)' \
            'cmake_minimum_required(VERSION 4.0)'
        '';
      });
    })
  ];
```
