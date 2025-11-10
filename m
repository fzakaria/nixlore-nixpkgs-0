From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: neovim and various plugins no longer build with nix 2.24.15
Date: Mon, 10 Nov 2025 09:31:48 +0000
Message-ID: <459461.c3510430929@nixpkgs.nixlore.dev>
In-Reply-To: <459461@nixpkgs.nixlore.dev>
References: <459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459461#issuecomment-3510430929
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more data:
- I could build successfully on a very similar machine with same OS and Nix versions.

On first machine with observed failure:

- No corruption found with `nix-store --verify --check-contents --repair`.
- GC'd the entire `/nix/store`. Not a single file left. `nix-build -A vimPlugins.bufdelete-nvim --builders ''` still failed. 
- Deleted `~/.cache/nix` and GC'd the entire `/nix/store`. Not a single file left. `nix-build -A vimPlugins.bufdelete-nvim --builders ''` still failed with same error.

Any ideas?
