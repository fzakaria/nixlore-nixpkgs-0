From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 22:49:37 +0000
Message-ID: <590951.c7052523227@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7052523227
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs.overlays = [
    (final: prev: {
      # vectorscan has trouble with pre-SSE4.2 machine. Hyperscan, deprecated, and removed in unstable, does not.
      vectorscan = (import (pkgs.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        rev = "ab5c18fdedfc8f9bbc9d773f10a540790e2787a7"; # from nixos-26.05
        sha256 = "sha256-iKXCN36qYfBni+3nH4vAd98/kshoIsPB2S9mYWhma30=";
      }) { system = pkgs.system; }).hyperscan;
    })
  ];
```
