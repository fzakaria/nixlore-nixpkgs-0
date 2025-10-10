From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.prince781.vala: init at 1.1.0
Date: Fri, 10 Oct 2025 09:30:34 +0000
Message-ID: <450393.r3322196523@nixpkgs.nixlore.dev>
In-Reply-To: <450393@nixpkgs.nixlore.dev>
References: <450393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450393#pullrequestreview-3322196523
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested with:

```nix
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

If fails with error:

```
 error: undefined variable 'prince781'
       at «string»:10:5:
            9|   vscodeExtensions = with pkgs.vscode-extensions; [
           10|     prince781.vala
             |     ^
           11|   ];
```

I think there's an entry missing from: https://github.com/2hexed/nixpkgs/blob/02946fff2c7d49532c8d8e82f25823986485271c/pkgs/applications/editors/vscode/extensions/default.nix
