From: "MultiCoreNop" <MultiCoreNop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Hangs with all plugins failing to load on nixpkgs unstable
Date: Sun, 12 Apr 2026 17:15:21 +0000
Message-ID: <506354.c4232024692@nixpkgs.nixlore.dev>
In-Reply-To: <506354@nixpkgs.nixlore.dev>
References: <506354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506354#issuecomment-4232024692
X-GitHub-Login: MultiCoreNop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(copy & paste from https://github.com/logseq/logseq/issues/12493#issuecomment-4232023049)

seems like an Electron incompatibility (or a bug in Electron itself?)
Logseq 0.10.14 used Electron 34.5.6 while the nixpkgs version, while the nixpkgs version used 38.2.2 (which worked)
Logseq 0.10.15 uses 38.4.0 while nixpkgs/nixos-25.11 uses 41.0.2

electron_38 (38.8.4) is marked insecure in nixpkgs, but you can run a Logseq with 38 by using:
```
NIXPKGS_ALLOW_INSECURE=1 nix run --impure --expr 'let pkgs = import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/54170c54449ea4d6725efd30d719c5e505f1c10e.tar.gz"; sha256 = "sha256-nwASzrRDD1JBEu/o8ekKYEXm/oJW6EMCzCRdrwcLe90="; }) {}; in (pkgs.logseq.override { electron = pkgs.electron_38; })'
```
(54170c54449ea4d6725efd30d719c5e505f1c10e is currently head of nixpkgs/nixos-25.11)

This version of Logseq starts just fine and plugins load.

I also tried electron_39 (39.8.2)
```
nix run --impure --expr 'let pkgs = import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/54170c54449ea4d6725efd30d719c5e505f1c10e.tar.gz"; sha256 = "sha256-nwASzrRDD1JBEu/o8ekKYEXm/oJW6EMCzCRdrwcLe90="; }) {}; in (pkgs.logseq.override { electron = pkgs.electron_39; })'
```
which works as well

electron_40 (40.8.2) already shows the problematic plugin behavior (which makes me think it's more likely an issue on Logseq's side than on the Electron side).

So, this issue is probably more a "Logseq incompatible with current Electron" than "plugins stopped working".
