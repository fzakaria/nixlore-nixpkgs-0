From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: remove unused test dependencies
Date: Tue, 09 Sep 2025 15:41:52 +0000
Message-ID: <437833.rc2334056797@nixpkgs.nixlore.dev>
In-Reply-To: <437833.patch.44da303307c6@nixpkgs.nixlore.dev>
References: <437833@nixpkgs.nixlore.dev> <437833.patch.44da303307c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437833#discussion_r2334056797
X-GitHub-Login: dtomvan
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

By the way, since the `ts_parser_parse` apparently can crash on `-O3` on GCC14 on aarch64, is there any use in reapplying this in the main `tree-sitter` package [here](https://github.com/tree-sitter/tree-sitter/blob/3c1f02a7f9715029a2ad1778c00e93717192f234/lib/src/parser.c#L2100)?
