From: "yobson" <yobson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.xserver.desktopManager.enlightenment: Python Interpreter not supported
Date: Wed, 04 Mar 2026 00:38:08 +0000
Message-ID: <491166.c3994463619@nixpkgs.nixlore.dev>
In-Reply-To: <491166@nixpkgs.nixlore.dev>
References: <491166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491166#issuecomment-3994463619
X-GitHub-Login: yobson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! I think I've found a work-around and also found the source of the bug:
1. The package that causes the error is `enlightenment.econnman`. This is the only one that depends on `pythonefl`. So for now, we can get around this by removing econnman from the enlightenment package and mark pythonefl as broken?

The temorary workaround is to add this to your nix config:
```
environment.enlightenment.excludePackages = [ pkgs.enlightenment.econnman ];
```

I would do it myself, but I don't have a flaked setup and so have no idea how to test a branch of nixpkgs
