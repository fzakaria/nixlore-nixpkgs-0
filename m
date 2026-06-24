From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Wed, 24 Jun 2026 13:32:03 +0000
Message-ID: <534051.c4789820076@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4789820076
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utop does not have jump to def so its unaffected (try it)

merlin completion, type info, error, rename, docs, etc. they all work just that the jump to def into stdlib source breaks (same for ocp-browser/index just missing goto source)

for me, i do use jump to definition but i almost never do that on stdlib functions and i believe this is the same for most ocaml devs.

remove-reference-to only swaps the hash to `eee...` and does not break any other functionality https://github.com/NixOS/nixpkgs/blob/f12a1fd9627eec961771171ca46cf05cbcce7a42/pkgs/build-support/remove-references-to/remove-references-to#L26

also, we are only touching cmt/cmti files, functional artifacts are never touched in the new hook added here https://github.com/ocaml/ocaml/blob/eef08fc14385ee1d35db03cb339328ab459dffe2/manual/src/cmds/unified-options.etex#L87

in the cmt definition https://github.com/ocaml/ocaml/blob/eef08fc14385ee1d35db03cb339328ab459dffe2/file_formats/cmt_format.mli#L53-L73 from the look of it, compiler path can only be possible to appear in fields like `cmt_sourcefile` `cmt_builddir` `cmt_loadpath` etc. typing info, AST info are never touched

i'm almost 100% sure utop/ocp-index never touches cmt/cmti files but i'm too lazy to search thru the code

merlin: https://github.com/ocaml/merlin/blob/6b3613715f92ecb466fe0377473201e382368edd/src/analysis/locate.ml#L312-L346

feel free to prove me wrong (or a patch to get `dev` multi output drv working) after trying it or with link to source ;)
