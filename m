From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: SSO hangs
Date: Wed, 27 May 2026 13:47:55 +0000
Message-ID: <524832.c4555109101@nixpkgs.nixlore.dev>
In-Reply-To: <524832@nixpkgs.nixlore.dev>
References: <524832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524832#issuecomment-4555109101
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quickfix for someone currently encountering this issue:
```
  nixpkgs.overlays = [
    (final: prev: {
      zoom-us = prev.zoom-us.override {
        targetPkgsFixed = [ prev.xcbutil ];
      };
    })
  ];
```
