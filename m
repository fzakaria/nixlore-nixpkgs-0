From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: only build tests that can work on current feature flags
Date: Fri, 09 Oct 2026 08:49:56 +0000
Message-ID: <541437.rc4228338304@nixpkgs.nixlore.dev>
In-Reply-To: <541437.rc4020985974@nixpkgs.nixlore.dev>
References: <541437@nixpkgs.nixlore.dev> <541437.rc4020985974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541437#discussion_r4228338304
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix

That wouldn't work unless we remove all the `useX` flags from the signature as `args@{ … }` captures only contain keys that don't have default values :(
```nix
# test.nix
let
  lib = import <nixpkgs/lib>;
  f = args@{ foo, useBar, useZes ? (foo != null) }: {
    inherit foo args;
    uses = lib.filterAttrs (n: _: lib.hasPrefix "use" n) args;
  };
in
f {
  useBar = false;
  foo = "foo";
}
```
```shell
$ nix eval --json -f test.nix
{
  "args": {
    "foo": "foo",
    "useBar": false
  },
  "foo": "foo",
  "uses": {
    "useBar": false
  }
}
```
