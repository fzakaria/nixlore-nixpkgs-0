From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Sun, 21 Jun 2026 22:26:49 +0000
Message-ID: <534051.c4763478041@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4763478041
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the linked PR, i think there are currently 2 issues universal to ocaml packages

the first one is all (need verification) the ocaml package have reference to the compiler itself so the output closure is very big (the compiler itself is all good)

the other problem is some built package have both lib and bin (and/or man), when using those packages as lib, bin is brought in anyways even though they are not needed (this is why mdx have the bin/lib split)

for the first one, i've ran some checks, it seems that only cmt/cmti files are referenced in the closure e.g.

```console
$ nom build .#ocamlPackages.eio
these 10 paths will be fetched (3.2 MiB download, 14.6 MiB unpacked):
  /nix/store/yq6abqmld9kp25nd0p3ndax2pn6ig1jn-ocaml5.4.1-bigstringaf-0.10.0
  /nix/store/jjsvwb33xvi172r4cnh3wx10v32xd1n0-ocaml5.4.1-cstruct-6.2.0
  /nix/store/wwgql2mqmibfrb0sdh7radgi145in5dq-ocaml5.4.1-domain-local-await-1.0.1
  /nix/store/8mr6l0maysyraysnkm2qfas1rnfhdmy2-ocaml5.4.1-eio-1.3
  /nix/store/idy9zx61cl92hz66z92v34a9zzcmam6q-ocaml5.4.1-hmap-0.8.1
  /nix/store/51smasadky9w5f84p1r25mb9yxrcfnr6-ocaml5.4.1-lwt-dllist-1.0.1
  /nix/store/7nsimk6qhb45wgijll00h76yxqy5hki9-ocaml5.4.1-mtime-2.1.0
  /nix/store/gkan8126w1qhl1gfj33p11mpwhc1vndk-ocaml5.4.1-optint-0.3.0
  /nix/store/7182hm5617xm1w8wxjd242razzzd9m7k-ocaml5.4.1-psq-0.2.1
  /nix/store/b5wyc4al7fr50427gchaq0w6mk59nhjm-ocaml5.4.1-thread-table-1.0.0
copying path '/nix/store/jjsvwb33xvi172r4cnh3wx10v32xd1n0-ocaml5.4.1-cstruct-6.2.0' from 'https://cache.ysun.co'
copying path '/nix/store/51smasadky9w5f84p1r25mb9yxrcfnr6-ocaml5.4.1-lwt-dllist-1.0.1' from 'https://cache.ysun.co'
copying path '/nix/store/7nsimk6qhb45wgijll00h76yxqy5hki9-ocaml5.4.1-mtime-2.1.0' from 'https://cache.ysun.co'
copying path '/nix/store/gkan8126w1qhl1gfj33p11mpwhc1vndk-ocaml5.4.1-optint-0.3.0' from 'https://cache.ysun.co'
copying path '/nix/store/b5wyc4al7fr50427gchaq0w6mk59nhjm-ocaml5.4.1-thread-table-1.0.0' from 'https://cache.nixos.org'
copying path '/nix/store/idy9zx61cl92hz66z92v34a9zzcmam6q-ocaml5.4.1-hmap-0.8.1' from 'https://cache.ysun.co'
copying path '/nix/store/yq6abqmld9kp25nd0p3ndax2pn6ig1jn-ocaml5.4.1-bigstringaf-0.10.0' from 'https://cache.ysun.co'
copying path '/nix/store/7182hm5617xm1w8wxjd242razzzd9m7k-ocaml5.4.1-psq-0.2.1' from 'https://cache.ysun.co'
copying path '/nix/store/wwgql2mqmibfrb0sdh7radgi145in5dq-ocaml5.4.1-domain-local-await-1.0.1' from 'https://cache.nixos.org'
copying path '/nix/store/8mr6l0maysyraysnkm2qfas1rnfhdmy2-ocaml5.4.1-eio-1.3' from 'https://cache.nixos.org'
┏━━━ Downloads        │ Host
┃        │      │     │ localhost
┃        │ ↓  3 │     │ [1]: https://cache.nixos.org
┃        │ ↓  7 │     │ [2]: https://cache.ysun.co
┗━ ∑ ↓ 0 │ ↓ 10 │ ⏸ 0 │ Finished at 00:18:43 after 5s
$ nix-store -q --references ./result | grep -- -ocaml-
/nix/store/81yy39njdh1d5796qn84inbqq56fh71v-ocaml-5.4.1
$ grep -ral /nix/store/81yy39njdh1d5796qn84inbqq56fh71v-ocaml-5.4.1 ./result/
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Time.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Condition.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Buf_read.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Buf_read.cmt
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Resource.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/eio__.cmt
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Stream.cmt
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Flow.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Lazy.cmt
./result/lib/ocaml/5.4.1/site-lib/eio/eio__Waiters.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/core/eio__core__Promise.cmt
./result/lib/ocaml/5.4.1/site-lib/eio/core/eio__core.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/core/eio__core__Cells.cmti
./result/lib/ocaml/5.4.1/site-lib/eio/core/eio__core__Exn.cmt
...
```

i've never heard of cmt/cmti files before this but it seems its used for lsps to locate source file location, etc. (so basically by nuking these references downstream users can't go to reference into stdlib, and we are exchanging this for way way way smaller closures)

as for the solution to the second problem i think it should be kept per package opt-in just like mdx, reviewer should be more mindful on this in the future
