From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Fri, 09 Oct 2026 08:59:53 +0000
Message-ID: <527897.c6077781309@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-6077781309
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`105-sympath` is a very specific test that relies on OS behaviour regarding nested symbolic directory links. It is fragile as it relies on the precise behaviour of several shell utilities like `pwd` or the `$PWD` special environment variable. This test should be disabled on darwin, e.g. with:
```nix
  checkPhase = optionalString isDarwin ''rm t/apenwarr-105-sympath.t'' + ''
    ...
  '';
```
