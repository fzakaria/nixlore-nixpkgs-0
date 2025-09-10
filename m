From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: remove unused test dependencies
Date: Wed, 10 Sep 2025 05:40:05 +0000
Message-ID: <437833.rc2335613002@nixpkgs.nixlore.dev>
In-Reply-To: <437833.rc2334056797@nixpkgs.nixlore.dev>
References: <437833@nixpkgs.nixlore.dev> <437833.rc2334056797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437833#discussion_r2335613002
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/segfault-patch.diff b/pkgs/development/python-modules/tree-sitter/segfault-patch.diff
> @@ -1,13 +0,0 @@
> ---- i/tree_sitter/core/lib/src/parser.c
> -+++ w/tree_sitter/core/lib/src/parser.c
> -@@ -2084,6 +2084,10 @@ void ts_parser_reset(TSParser *self) {
> -   self->parse_state = (TSParseState) {0};
> - }
> - 
> -+// FIXME: see tree-sitter/py-tree-sitter#330

If someone can find a reproducer for it, then definitely. I use some tools regularly that depend on tree-sitter (mostly neovim) on aarch64-linux too, which I'm pretty sure it calls that parse function, but I haven't got a segfault ever with it.

Maybe those CLI tools use a different implementation than py-tree-sitter, or this is a problem with python+gcc 14, or with the testing framework, I'm not sure. Due to my lack of proper experience with C/C++, I wasn't able to reproduce this without getting Python, or without getting Nix involved.

Since we only observed this in py-tree-sitter tests, I'd prefer to not add this patch. If you think it's better to be safe than sorry, I'm not stopping you from adding it :)
