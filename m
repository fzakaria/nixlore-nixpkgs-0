From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:58:40 +0000
Message-ID: <570530.c5998136602@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#issuecomment-5998136602
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look. I've adjusted this to take `lua5_5` explicitly and bind it locally as `lua`, following the existing patterns in [fcitx5-lua](https://github.com/NixOS/nixpkgs/blob/2f316798a433574fd253e651926a729563b61cb9/pkgs/by-name/fc/fcitx5-lua/package.nix#L14) and [diod](https://github.com/NixOS/nixpkgs/blob/2f316798a433574fd253e651926a729563b61cb9/pkgs/by-name/di/diod/package.nix#L15).

This keeps the default version explicit in the package without a top-level override. The existing `lua.pkgs.isLuaJIT` check still follows the selected interpreter. Users can select LuaJIT with `vim-full.override { lua5_5 = pkgs.luajit; }`, or supply another supported Lua version through the same input.
