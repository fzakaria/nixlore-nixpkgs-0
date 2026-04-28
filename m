From: "rriski" <rriski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim: broken jjdescription.vim syntax file - get(:g, ...) should be get(g:, ...)
Date: Tue, 28 Apr 2026 16:43:24 +0000
Message-ID: <514466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514466
X-GitHub-Login: rriski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syntax file at `share/vim/vim92/syntax/jjdescription.vim` contains invalid vimscript.

The bug is on line 27:
`vim
get(:g, 'gitcommit_summary_length', 50)
`

Should be:
`vim
get(g:, 'gitcommit_summary_length', 50)
`

The extra colon between `get` and `,` causes E121 undefined variable error when editing .jjdescription files.

Steps to reproduce:
1. Open any .jjdescription file in vim/neovim
2. Error: E121: Undefined variable: :g

Version: vim-9.2.0340 (nixpkgs unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514466
