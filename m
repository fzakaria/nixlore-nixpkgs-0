From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.gplane.wasm-language-tools: init at 1.16.0
Date: Fri, 02 Jan 2026 20:42:54 +0000
Message-ID: <463362.r3623862694@nixpkgs.nixlore.dev>
In-Reply-To: <463362@nixpkgs.nixlore.dev>
References: <463362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463362#pullrequestreview-3623862694
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with:
```nix
NIXPKGS_ALLOW_UNFREE=1 nix-build -E '
  { remote }:
  let
    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;
    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) {};
  in with pkgs; vscode-with-extensions.override {
    vscodeExtensions = [
      vscode-extensions.gplane.wasm-language-tools
   ];
  }
' --argstr remote \
    "samestep:vscode-extensions.gplane.wasm-language-tools"
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
