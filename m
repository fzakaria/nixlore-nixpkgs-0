From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: remove unused test dependencies
Date: Tue, 23 Sep 2025 04:42:15 +0000
Message-ID: <437833.rc2371118166@nixpkgs.nixlore.dev>
In-Reply-To: <437833.rc2334056797@nixpkgs.nixlore.dev>
References: <437833@nixpkgs.nixlore.dev> <437833.rc2334056797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437833#discussion_r2371118166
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

Just out of curiosity, I tried to reproduce the test segmentation fail, but looks like it was fixed. Known commit that still fails to build is 26441e09b080cc993e03bdf37992bf0cdc93f2dc one that builds is d5fadba15bda60ab598026b0b526f2d61f91a11c. It's a staging next merge so I didn't go deeper, but I suspect it was fixed in #393857.
