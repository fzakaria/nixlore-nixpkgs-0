From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9967 -> 10069
Date: Sat, 25 Jul 2026 00:03:08 +0000
Message-ID: <543759.c5075705347@nixpkgs.nixlore.dev>
In-Reply-To: <543759@nixpkgs.nixlore.dev>
References: <543759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543759#issuecomment-5075705347
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay useful for local fix. 
```nix
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (python-final: python-prev: {
          gguf = python-prev.gguf.overridePythonAttrs (oldAttrs: {
            dontCheckPythonMetadata = true;
          });
        })
      ];
    })
  ];
```
