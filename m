From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 22 Mar 2026 11:29:52 +0000
Message-ID: <489883.c4106064300@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4106064300
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very hacky, but works:

```nix
{ pkgs, ... }:
let
  # or maybe you could use flake inputs here
  patched-nixpkgs-src = builtins.fetchTarball {
    url = "https://github.com/TomaSajt/nixpkgs/archive/throne.tar.gz";
    sha256 = "sha256:0rjc679dgzi7ls4fdi4sswndsw9cxz5is8sj7xnznwzgaaaj67ji";
  };

  patched-pkgs = import patched-nixpkgs-src { inherit (pkgs.stdenv.hostPlatform) system; };
in
...
```

```nix
...
  disabledModules = [ "programs/throne.nix" ];
  imports = [ "${patched-nixpkgs-src}/nixos/modules/programs/throne.nix" ];
  
  programs.throne = {
    enable = true;
    tunMode.enable = true;
    package = patched-pkgs.throne; # IMPORTANT
  };
...
```
