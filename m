From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_less_691_=E2=86=92_693?=
Date: Thu, 05 Mar 2026 09:18:10 +0000
Message-ID: <495535.c4003558673@nixpkgs.nixlore.dev>
In-Reply-To: <495535@nixpkgs.nixlore.dev>
References: <495535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495535#issuecomment-4003558673
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, in case you're affected by the bug in less 691 with kitty and on NixOS, you can change less to the newer version without a massive rebuild using `replaceDependencies`, e.g.

```nix
{ pkgs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      less-patched =
        let
          version = "692";
        in
        prev.less.overrideAttrs {
          src = prev.fetchzip {
            url = "https://www.greenwoodsoftware.com/less/less-${version}.tar.gz";
            hash = "sha256-Imc5m0jh85vfsNhA9iqvfBb2MSQul7PYqm1Ppe75UGA=";
          };
          inherit version;
        };
    })
  ];
  system.replaceDependencies.replacements = [
    {
      oldDependency = pkgs.less;
      newDependency = pkgs.less-patched;
    }
  ];
};
```

This will also change less in $PATH to the new version, despite what the name "replaceDependencies" might imply:

```
$ less --version
less 692 (PCRE2 regular expressions)
```

An overlay is obviously not strictly necessary if you're not using the package anywhere else.
