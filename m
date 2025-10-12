From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.prince781.vala: init at 1.1.0
Date: Sun, 12 Oct 2025 08:44:54 +0000
Message-ID: <450393.c3394075135@nixpkgs.nixlore.dev>
In-Reply-To: <450393@nixpkgs.nixlore.dev>
References: <450393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450393#issuecomment-3394075135
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra Ran this again

```bash
nix-build --expr '
let
  src  = builtins.fetchTarball
    "https://github.com/2hexed/nixpkgs/archive/vscode-extension-vala.tar.gz";
  pkgs = import src { config.allowUnfree = true; };
in
pkgs.vscode-with-extensions.override {
  vscode = pkgs.vscode; 
  vscodeExtensions = with pkgs.vscode-extensions; [
    prince781.vala
  ];
}'
```

and this gave me the false positive, as it's picking up the `vala-language-server` on my $PATH.

Opening up a PR to fix this, thanks for spotting it
