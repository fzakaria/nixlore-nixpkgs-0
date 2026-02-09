From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: cannot install together with corepack
Date: Mon, 09 Feb 2026 14:24:05 +0000
Message-ID: <482918.c3872031385@nixpkgs.nixlore.dev>
In-Reply-To: <482918@nixpkgs.nixlore.dev>
References: <482918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482918#issuecomment-3872031385
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/487796 makes it possible to install Node.js without Corepack, so the following should work (once it's reached unstable):

```nix
{ lib, pkgs, ... }:

{
  home.packages = with pkgs; [
    nodejs-slim
    nodejs-slim.npm
    corepack
    # ...
  ];

  # ...
}
```
