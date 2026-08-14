From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Fri, 14 Aug 2026 13:41:45 +0000
Message-ID: <471079.c5293983017@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5293983017
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed a proposed fix here: #551302
> 
> EDIT: aand it's merged immediately haha.

The PR landed on unstable, I tested it, and now it's working. Here is my final NixOS config for Ark with R packages:

```nix
let
  rPackagesList = with pkgs.rPackages; [
    tidyverse
  ];
  arkWithPackages = pkgs.ark.override { R = rWithPackages; };
in
{
  environment = {
    sessionVariables = {
      JUPYTER_PATH = pkgs.jupyter-kernel.create {
        definitions = {
          ark = (pkgs.r-ark-kernel.override { ark = arkWithPackages; }).definition;
        };
      };
    };
  };
  users = {
    users."name" = {
      packages = with pkgs; [
        arkWithPackages
      ];
    };
  };
}
```

This PR now can be closed, since all the intended behavior was implemented.
