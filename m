From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: use `installFonts` hook
Date: Tue, 19 May 2026 14:38:10 +0000
Message-ID: <521778.c4488858604@nixpkgs.nixlore.dev>
In-Reply-To: <521778@nixpkgs.nixlore.dev>
References: <521778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521778#issuecomment-4488858604
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HigherOrderLogic `diffoscope` with this command:
```sh
remote="HigherOrderLogic:pkgs/material-symbols" package="material-symbols" \
  && nom-build -A $package -o result-local \
  && nom-build -E "
    { remote }: let
      parts = builtins.split \":\" remote;
      owner = builtins.elemAt parts 0;
      branch = builtins.elemAt parts 2;

      pkgs = import (fetchTarball {
        url = \"https://github.com/\${owner}/nixpkgs/archive/\${branch}.tar.gz\";
      }) {};
    in pkgs.$package" \
    --argstr remote "$remote" -o result-remote \
  && nix-shell -p diffoscope --run "diffoscope result-local result-remote"
```
