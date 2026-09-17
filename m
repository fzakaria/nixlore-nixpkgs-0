From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Thu, 17 Sep 2026 05:26:07 +0000
Message-ID: <548442.c5709248256@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-5709248256
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `neovim` broke in `staging` as:
```
$ nix build --no-link -f. neovim -j1
...
python3> structuredAttrs is enabled
python3> created 311 symlinks in user environment
luajit> structuredAttrs is enabled
luajit> created 16 symlinks in user environment
luajit> <stdin>: In function 'main':
luajit> <stdin>:64:6: error: #error --suffix LUA_PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `;`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:
luajit> <stdin>:67:6: error: #error --suffix LUA_CPATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `;`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:
error: Cannot build '/nix/store/35hlvgcd7rrsyznnhd989fs1yjnc9n4p-luajit-2.1.1785763465-env.drv'.
```
