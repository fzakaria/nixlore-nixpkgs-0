From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: neovim and various plugins no longer build with nix 2.24.15
Date: Sun, 09 Nov 2025 11:57:11 +0000
Message-ID: <459461.c3508074338@nixpkgs.nixlore.dev>
In-Reply-To: <459461@nixpkgs.nixlore.dev>
References: <459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459461#issuecomment-3508074338
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce. Tried to build this with `nix (Nix) 2.24.15` using the command

```
nix-build -A vimPlugins.bufdelete-nvim --store $(pwd)/../nixpkgs/testing --builders ''
```

such that the build doesn't get forwarded to any daemon.

Tested on nixpkgs rev c6fee0186b60f4a93d2008212db3330f065b4908 (and on 25.05 rev b58bbfa37e2e597c03e7c7981a123c5edee875bc to be extra sure).

Are you sure that the Nix used for building this is 2.24?
Remember, `nix-build --version` only tells you the version of the _client_, but the not of the daemon (or remote Nix in case of distributed builds) that actually does the building.
