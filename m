From: "mikegerber" <mikegerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode 1.144.0
Date: Sat, 07 Nov 2026 19:01:06 +0000
Message-ID: <584492.c6711691369@nixpkgs.nixlore.dev>
In-Reply-To: <584492@nixpkgs.nixlore.dev>
References: <584492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584492#issuecomment-6711691369
X-GitHub-Login: mikegerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-26.05 does not have this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/generic.nix#L478-L482

Workaround:

```nix
        vscode = pkgs.vscode.overrideAttrs (old: {
          # ln: target 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
          postPatch = builtins.replaceStrings
            [ "resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
            [ "resources/app/node_modules/@vscode/ripgrep-universal/bin/linux-x64/rg" ]
            old.postPatch;
        });
```
