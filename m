From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envio: 0.6.1 -> 0.7.0; add nix-update-script
Date: Fri, 01 May 2026 11:13:59 +0000
Message-ID: <514162.c4359031098@nixpkgs.nixlore.dev>
In-Reply-To: <514162@nixpkgs.nixlore.dev>
References: <514162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514162#issuecomment-4359031098
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be by adding `dbus` to `buildInputs :eyes:  @afh 
```sh
nix-build -E '
    let remote = "afh:fix-envio-changelog";

    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;

    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) {};

  in with pkgs; envio.overrideAttrs (p: {
    buildInputs = (p.buildInputs or []) ++ [ dbus ];
  })' --cores 16
```
