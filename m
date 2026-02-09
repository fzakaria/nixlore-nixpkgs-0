From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.mdx: bad interaction with logs.lwt
Date: Mon, 09 Feb 2026 12:50:38 +0000
Message-ID: <488715.c3871526321@nixpkgs.nixlore.dev>
In-Reply-To: <488715@nixpkgs.nixlore.dev>
References: <488715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488715#issuecomment-3871526321
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to fix the issue in my small reproduction case, but unfortunately I can't do this in my real situation because I need the `mdx.top` library to be installed :

```shell-session
$ dune build @all                                           
File "dune", lines 1-5, characters 0-80:
1 | (mdx
2 |  (libraries ecma-sl)
3 |  (deps
4 |   %{bin:ecma-sl}
5 |   (source_tree test/toyecma)))
Error: Library "mdx.top" not found.
-> required by _build/default/mdx_gen.bc.exe
-> required by alias all
```
