From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: PDF conversion fails due to gotenberg version
Date: Mon, 07 Dec 2026 18:09:14 +0000
Message-ID: <598858.c7491498398@nixpkgs.nixlore.dev>
In-Reply-To: <598858@nixpkgs.nixlore.dev>
References: <598858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598858#issuecomment-7491498398
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by pinning the gotenberg version to the one from 26.05 (8.40.0).

```nix
services.gotenberg.package = (builtins.getFlake "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst?narHash=sha256-TrIgIRbebWgLXtGxWebQQ3+/421M7x6bwvyOfuLiz8o=").legacyPackages.${pkgs.stdenv.hostPlatform.system}.gotenberg;
```



Would it make sense to add a `gotenberg_8` package and set it as the default for paperless-ngx?
Although I can see this causing issues if there are other services that are only compatible with gotenberg 9.
