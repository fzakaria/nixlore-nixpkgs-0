From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Sat, 29 Nov 2025 10:58:53 +0000
Message-ID: <464965.c3591563602@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3591563602
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

citrix_workspace.nix 
```
# shell.nix
let
  # We pin to a specific nixpkgs commit for reproducibility.
  # Last updated: 2024-04-29. Check for new commits at https://status.nixos.org.
  pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/fdffe2bb460892924c31a736ac3b596d613d2cc5.tar.gz") {};
in pkgs.mkShell {
    packages = with pkgs; [
      citrix_workspace
    ];
}
```
```bash
$ nix-shell citrix_workspace.nix
...
       error: Package ‘citrix-workspace-25.05.0.44’ in /nix/store/6xi5ym93naxb6crrlasxnnbfdqdik9nw-source/pkgs/applications/networking/remote/citrix-workspace/generic.nix:319 has an unfree license (‘unfree’), refusing to evaluate.
doesn't see 25.08.88 
```

```bash
$ git clone https://github.com/NixOS/nixpkgs.git
$ cd nixpkgs
$ git checkout fdffe2bb460892924c31a736ac3b596d613d2cc5
fatal: unable to read tree (fdffe2bb460892924c31a736ac3b596d613d2cc5)
```
Maybe you can just merge it? We'll reopen it if it doesn't work... I believe you that it's fixed...
