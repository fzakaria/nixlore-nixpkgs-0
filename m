From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: neovim and various plugins no longer build with nix 2.24.15
Date: Sun, 09 Nov 2025 13:40:13 +0000
Message-ID: <459461.c3508328998@nixpkgs.nixlore.dev>
In-Reply-To: <459461@nixpkgs.nixlore.dev>
References: <459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459461#issuecomment-3508328998
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. So this is curious. Indeed this also works for me:

```
nix-build -A vimPlugins.bufdelete-nvim --store $(pwd)/../nixpkgs/testing --builders ''
```

But there are no remote builders and `nix` and `nix-deamon` are both 2.24.15 

If something has been corrupted in `/nix/store` it is not found with `nix-build -A vimPlugins.bufdelete-nvim --builders '' --repair` which fails with same

```
...
       last 1 log lines:
> /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh: line 2: /setup: No such file or directory
```
