From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Fri, 12 Dec 2025 14:55:51 +0000
Message-ID: <463239.c3646818401@nixpkgs.nixlore.dev>
In-Reply-To: <463239@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#issuecomment-3646818401
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from splitting the commits, contrary to the advice of @aleclearmind the preferred method for building nim packages for nix is using the builder, [buildNimPackage](https://nixos.org/manual/nixpkgs/stable/#buildNimPackage).

So the package.nix should look like this:

```nix
{
  lib,
  fetchFromGitHub,
  buildNimPackage,
}:
buildNimPackage (finalAttrs: {

  pname = "nitchrevived";
  version = "0.1.7.5";

  src = fetchFromGitHub {
    owner = "gnuvalerie";
    repo = "nitchrevived";
    tag = "${finalAttrs.version}";
    sha256 = "sha256-R0grP4QcQeTvUAvSYCAxwD0Nw3fEXPWP3ImE60lK3QA=";
  };

  nimFlags = [
    "-d:danger"
    "--opt:speed"
    # "--passC:-march=native"
    "--passC:-O3"
    "--passL:-s"
  ];

  preConfigure = ''
    cd src
  '';

  meta = ...
```
