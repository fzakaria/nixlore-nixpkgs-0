From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 15:16:29 +0000
Message-ID: <551178.c5255092688@nixpkgs.nixlore.dev>
In-Reply-To: <551178@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#issuecomment-5255092688
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki , following up from https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5251563736, could this test be added to the suite ?
```nix
  testPkgsOptionDependsOnConfig =
    let
      pkgs = import nixpkgsPath {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      expr =
        (evalNixos [
          ({ config, lib, ... }: { nixpkgs.pkgs = lib.mkIf (config.nixpkgs.config == { }) pkgs; })
        ]).pkgs.config.allowUnfree;
      expected = true;
    };
```
