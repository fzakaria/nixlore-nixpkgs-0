From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron: allow use of suid sandbox
Date: Wed, 14 Oct 2026 08:38:35 +0000
Message-ID: <560945.c6164367798@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945#issuecomment-6164367798
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably, but I don't see how I could check/test anything about that, because I can't find where electron-bin is used:
```bash
$ rg electron | grep 'electron[^ ,)}/]*bin'
pkgs/top-level/aliases.nix:  electron_35-bin = throw "electron_35-bin has been removed in favor of newer versions"; # Added 2025-11-06
pkgs/top-level/aliases.nix:  electron_36-bin = throw "electron_36-bin has been removed in favor of newer versions"; # Added 2026-02-02
pkgs/top-level/aliases.nix:  electron_37-bin = throw "electron_37-bin has been removed in favor of newer versions"; # Added 2026-03-20
pkgs/top-level/aliases.nix:  electron_38-bin = throw "electron_38-bin has been removed in favor of newer versions"; # Added 2026-07-07
pkgs/top-level/all-packages.nix:    electron_39-bin
pkgs/top-level/all-packages.nix:    electron_40-bin
pkgs/top-level/all-packages.nix:    electron_41-bin
pkgs/top-level/all-packages.nix:    electron_42-bin
pkgs/top-level/all-packages.nix:    electron_43-bin
pkgs/top-level/all-packages.nix:    electron_44-bin
pkgs/top-level/all-packages.nix:        electron_39 = electron_39-bin;
pkgs/top-level/all-packages.nix:        electron_40 = electron_40-bin;
pkgs/top-level/all-packages.nix:        electron_41 = electron_41-bin;
pkgs/top-level/all-packages.nix:          bin = electron_42-bin;
pkgs/top-level/all-packages.nix:          bin = electron_43-bin;
pkgs/top-level/all-packages.nix:          bin = electron_44-bin;
pkgs/top-level/all-packages.nix:  electron-bin = electron_43-bin;
pkgs/development/tools/electron/binary/update.py:# Relatice path to the electron-bin info.json
pkgs/development/tools/electron/binary/update.py:    """Update a given electron-bin or chromedriver release
pkgs/development/tools/electron/binary/update.py:    """
```
