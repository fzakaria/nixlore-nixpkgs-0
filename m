From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `rocqPackages` sub-attributes
Date: Fri, 25 Sep 2026 13:35:56 +0000
Message-ID: <562312.r5318308957@nixpkgs.nixlore.dev>
In-Reply-To: <562312@nixpkgs.nixlore.dev>
References: <562312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562312#pullrequestreview-5318308957
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be causing a bunch of build failures for me that didn't exist previously.

Example output from the end of one of the builds:
```
Warning: Cache directories could not be created: Permission denied; disabling
cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
(cd _build/default && /nix/store/l2ign5karyjimbgb3als1q5lvx80x205-ocaml-4.14.4/bin/ocamlopt.opt -w -40 -g -O3 -unbox-closures -I tools/.rocqmakefile.objs/byte -I tools/.rocqmakefile.objs/native -I />
File "tools/rocqmakefile.ml", line 115, characters 12-25:
115 |   let env = Boot.Env.init () in
                  ^^^^^^^^^^^^^
Error: Unbound value Boot.Env.init
(cd _build/default && /nix/store/l2ign5karyjimbgb3als1q5lvx80x205-ocaml-4.14.4/bin/ocamlc.opt -w -40 -g -bin-annot -I ide/rocqide/protocol/.protocol.objs/byte -I /nix/store/8gzfbjj2z8di0i7fl2pifn7m9>
File "ide/rocqide/protocol/xmlprotocol.ml", lines 120-129, characters 43-82:
120 | ...........................................match Pp.repr pp with
121 |     | Ppcmd_empty         -> constructor "ppdoc" "empty"  []
122 |     | Ppcmd_string s      -> constructor "ppdoc" "string" [of_string s]
123 |     | Ppcmd_glue sl       -> constructor "ppdoc" "glue"   [of_list of_pp sl]
124 |     | Ppcmd_box (bt,s)    -> constructor "ppdoc" "box"    [of_pair of_box of_pp (bt,s)]
125 |     | Ppcmd_tag (t,s)     -> constructor "ppdoc" "tag"    [of_pair of_string of_pp (t,s)]
126 |     | Ppcmd_print_break (i,j)
127 |                           -> constructor "ppdoc" "break"     [of_pair of_int of_int (i,j)]
128 |     | Ppcmd_force_newline -> constructor "ppdoc" "newline"   []
129 |     | Ppcmd_comment cmd   -> constructor "ppdoc" "comment" [of_list of_string cmd]
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
Here is an example of a case that is not matched:
Ppcmd_sized_string (_, _)
(cd _build/default && /nix/store/l2ign5karyjimbgb3als1q5lvx80x205-ocaml-4.14.4/bin/ocamlopt.opt -w -40 -g -O3 -unbox-closures -I ide/rocqide/protocol/.protocol.objs/byte -I ide/rocqide/protocol/.pro>
File "ide/rocqide/protocol/xmlprotocol.ml", lines 120-129, characters 43-82:
120 | ...........................................match Pp.repr pp with
121 |     | Ppcmd_empty         -> constructor "ppdoc" "empty"  []
122 |     | Ppcmd_string s      -> constructor "ppdoc" "string" [of_string s]
123 |     | Ppcmd_glue sl       -> constructor "ppdoc" "glue"   [of_list of_pp sl]
124 |     | Ppcmd_box (bt,s)    -> constructor "ppdoc" "box"    [of_pair of_box of_pp (bt,s)]
125 |     | Ppcmd_tag (t,s)     -> constructor "ppdoc" "tag"    [of_pair of_string of_pp (t,s)]
126 |     | Ppcmd_print_break (i,j)
127 |                           -> constructor "ppdoc" "break"     [of_pair of_int of_int (i,j)]
128 |     | Ppcmd_force_newline -> constructor "ppdoc" "newline"   []
129 |     | Ppcmd_comment cmd   -> constructor "ppdoc" "comment" [of_list of_string cmd]
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
Here is an example of a case that is not matched:
Ppcmd_sized_string (_, _)
(cd _build/default && /nix/store/l2ign5karyjimbgb3als1q5lvx80x205-ocaml-4.14.4/bin/ocamlopt.opt -w -40 -g -O3 -unbox-closures -I tools/coqdoc/.coqdoclib.objs/byte -I tools/coqdoc/.coqdoclib.objs/nat>
File "tools/coqdoc/cmdArgs.ml", line 191, characters 35-54:
191 |   "--coqlib", Arg.String (fun d -> Boot.Env.set_coqlib d),
                                         ^^^^^^^^^^^^^^^^^^^
Error: Unbound value Boot.Env.set_coqlib
(cd _build/default && /nix/store/l2ign5karyjimbgb3als1q5lvx80x205-ocaml-4.14.4/bin/ocamlopt.opt -w -40 -g -O3 -unbox-closures -I ide/rocqide/.idetop.eobjs/byte -I ide/rocqide/.idetop.eobjs/native -I>
File "ide/rocqide/idetop.ml", line 198, characters 16-40:
198 |   let name = if Printer.print_goal_names () then Some (Names.Id.to_string (Termops.evar_suggested_name env sigma g)) else None in
                      ^^^^^^^^^^^^^^^^^^^^^^^^
Error: Unbound value Printer.print_goal_names
Hint: Did you mean print_goal_name?
```
## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 34ca302a9572963c02e385c056be37c85ff51b77 → 6d3ca930ed99da0b10f05f069c104516684fe894

Expand this for a reproducible command.
```sh
npb --base 34ca302a9572963c02e385c056be37c85ff51b77 --head 6d3ca930ed99da0b10f05f069c104516684fe894 -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ❌ · 3 packages
- `coq_9_0`
- `coq_9_2`
- `coq_9_3`

✅ → ❔ · 1 package
- `compcert`

### `x86_64-linux`

✅ → ❌ · 3 packages
- `coq_9_0`
- `coq_9_2`
- `coq_9_3`

✅ → 🚫 · 1 package
- `compcert`
