From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phonopaper-cli: init at 0.1.0
Date: Thu, 16 Apr 2026 18:45:05 +0000
Message-ID: <510595.c4262587755@nixpkgs.nixlore.dev>
In-Reply-To: <510595@nixpkgs.nixlore.dev>
References: <510595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510595#issuecomment-4262587755
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to make it easier for people to use it in NixOS

it's still doable if you nixify your repo by including `default.nix` or `flake.nix`, either of which calls `callPackage` on a local copy of this recipe, like:
```nix
# default.nix
{
  pkgs ? import <nixpkgs> {}
}:
pkgs.callPackage ./package.nix {}

# package.nix
## the package.nix you submitted here, but with `src = ./.;`
```
(a flake would be a bit more convenient to quickly interact with from terminal, like `nix build github:evenfurther/phonopaper-rs`, but you can always do both)
