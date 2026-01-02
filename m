From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.i686-embedded.OVMF
Date: Fri, 02 Jan 2026 16:48:02 +0000
Message-ID: <474967.c3705760898@nixpkgs.nixlore.dev>
In-Reply-To: <474967@nixpkgs.nixlore.dev>
References: <474967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474967#issuecomment-3705760898
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can suppress these errors by adding the following to your overlay:
```nix
OVMF = prev.OVMF.overrideAttrs { env.NIX_CFLAGS_COMPILE = "-Wno-error=format"; };
```
