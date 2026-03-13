From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: remove excess pixmaps folder
Date: Fri, 13 Mar 2026 11:33:05 +0000
Message-ID: <495945.c4054458975@nixpkgs.nixlore.dev>
In-Reply-To: <495945@nixpkgs.nixlore.dev>
References: <495945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495945#issuecomment-4054458975
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as part of a nixpkgs-review I noticed that neovim-qt failed to build:

```
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6rkcwvkp02zdg88rl8mskkrzgyzmnf56-neovim-qt-0.2.19
       Last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/6rkcwvkp02zdg88rl8mskkrzgyzmnf56-neovim-qt-0.2.19/share/applications': No such file or directory
       ```
       
Maybe the line should have been kept and changed to `mkdir -p $out/share` instead
