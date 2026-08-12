From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Wed, 12 Aug 2026 12:57:27 +0000
Message-ID: <551178.c5267111534@nixpkgs.nixlore.dev>
In-Reply-To: <551178@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#issuecomment-5267111534
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hsjobeki , following up from [#550890 (comment)](https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5251563736), could this test be added to the suite ?
> 
> ```nix
>   testPkgsOptionDependsOnConfig =
>     let
>       pkgs = import nixpkgsPath {
>         inherit system;
>         config.allowUnfree = true;
>       };
>     in
>     {
>       expr =
>         (evalNixos [
>           ({ config, lib, ... }: { nixpkgs.pkgs = lib.mkIf (config.nixpkgs.config == { }) pkgs; })
>         ]).pkgs.config.allowUnfree;
>       expected = true;
>     };
> ```

Reading the  context from the comment. The use case behind this seems sharing nixpkgs (`pkgs`) instances. 
This relies on the mechanism to inject an external instance into nixos. I don't see how this test case guards against regressions in the prescribed use-case. 

I added a tests for checking the fundamental invariant itself: providing an external instance of nixpkgs.
