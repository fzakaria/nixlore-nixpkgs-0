From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 13:55:03 +0000
Message-ID: <518885.c4421362333@nixpkgs.nixlore.dev>
In-Reply-To: <518885@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#issuecomment-4421362333
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry picked onto my master branch https://github.com/BirdeeHub/nixpkgs

```
GITHUB_TOKEN=$(cat ~/.secrets/gitoke | awk -F= '{print $3 }') nix run nixpkgs\#nixpkgs-review -- rev "$(git rev-parse HEAD)"
```

commit I ran that on with the changes

```
git rev-parse HEAD
1c5d99f9933835300c4de317df1f9b46e1f941bb
```

previous commit without the changes (`fmit: 1.2.14 -> 1.3.3 (#518324)`)

```
git rev-parse HEAD~1
0bdd08c33a3f6311f3d9fbe13bac0a0996230ecc
```

```
--------- Impacted packages on 'x86_64-linux' ---------
3575 packages updated:
BIG
WALL
OF
PACKAGES
```

This is still going to be a really really long time...

But at least things seemed to be cached...


```
━ Dependency Graph:
┃       ┌─ ⏵ source
┃    ┌─ ⏸ vimplugin-vim-snipmate-0.90-unstable-2025-05-14
┃    │  ┌─ ⏵ source
┃    ├─ ⏸ vimplugin-copilot-lsp-0-unstable-2025-12-30
┃    │  ┌─ ⏵ source
┃    ├─ ⏸ vimplugin-vim-llvm-0-unstable-2025-12-27
┃    │  ┌─ ⏵ source
┃    ├─ ⏸ vimplugin-modus-themes.nvim-1.4.3
┃    │  ┌─ ⏵ source
┃    ├─ ⏸ vimplugin-d2-vim-0-unstable-2025-08-19
┃    │  ┌─ ⏵ pub-pointer_interceptor_web-0.10.2+1
┃    │  ├─ ⏵ pub-pointer_interceptor_platform_interface-0.10.0+1
┃    │  ├─ ⏵ pub-pointer_interceptor_ios-0.10.1
┃    │  ├─ ⏵ pub-pointer_interceptor-0.10.1+2
┃    ├─ ⏸ bluebubbles-1.15.4
┃    │  ┌─ ⏵ source ⏱ 3s (∅ 6s)
┃    ├─ ⏸ vimplugin-blink-nerdfont.nvim-0-unstable-2025-12-14
┃    │  ┌─ ⏵ source ⏱ 4s (∅ 6s)
┃    ├─ ⏸ vimplugin-nvzone-menu-0-unstable-2025-06-01
┃    │  ┌─ ⏵ source ⏱ 4s (∅ 6s)
┃    ├─ ⏸ vimplugin-heirline.nvim-1.0.8
┃    │  ┌─ ⏵ source ⏱ 4s (∅ 6s)
┃    ├─ ⏸ vimplugin-monaspace.nvim-0-unstable-2025-02-12
┃    │  ┌─ ⏵ source ⏱ 4s (∅ 6s)
┃    ├─ ⏸ vimplugin-yaml-schema-detect.nvim-0-unstable-2026-02-10
┃    │  ┌─ ⏵ source ⏱ 4s (∅ 6s)
┃    ├─ ⏸ vimplugin-nvim-rg-0-unstable-2026-04-15
┃ ┌─ ⏸ env
┃ ⏸ review-shell
┣━━━ Builds                │ Downloads             │ Host
┃    ⏵ 15 │ ✔ 441 │        │     │        │        │ localhost
┃         │       │        │     │ ↓ 2099 │        │ [1]: https://cache.nixos.org
┃         │       │        │     │ ↓   28 │        │ [2]: https://install.determinate.systems
┗━ ∑ ⏵ 15 │ ✔ 441 │ ⏸ 5280 │ ↓ 0 │ ↓ 2127 │ ⏸ 3270 │ ⏱ 7m19s
```

---

1000 in, they all seem to be building fine

Which makes sense. Before, the variable was not being set by luarocks, and now it is, presumably everyone before got along fine without it or worked around it when it wasnt set on the nix version.

---

Edit: mudlet failing, but seemingly in its own build after the lua build, otherwise, it is still going

```
┏━ 1 Errors:
 ⋮
┃        Last 25 log lines:
┃        >   177 |     ((ptr)->hash == (hash_val) && EQUAL((tab), (key_), (ptr)->key))
┃        >       |                                   ^~~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:975:22: note: in expansion of macro 'PTR_EQUAL'
┃        >   975 |         st_assert (! PTR_EQUAL(tab, &entries[bin - ENTRY_BASE], hash_value, key));
┃        >       |                      ^~~~~~~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c: In function 'find_table_bin_ptr_and_reserve':
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:175:40: error: too many arguments to function '(int (*)(void))tab->type->compare'; expected 0, have 2
┃        >   175 | #define EQUAL(tab,x,y) ((x) == (y) || (*(tab)->type->compare)((x),(y)) == 0)
┃        >       |                                       ~^~~~~~~~~~~~~~~~~~~~~~ ~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:177:35: note: in expansion of macro 'EQUAL'
┃        >   177 |     ((ptr)->hash == (hash_val) && EQUAL((tab), (key_), (ptr)->key))
┃        >       |                                   ^~~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:1032:17: note: in expansion of macro 'PTR_EQUAL'
┃        >  1032 |             if (PTR_EQUAL(tab, &entries[entry_index - ENTRY_BASE], curr_hash_value, key))
┃        >       |                 ^~~~~~~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c: In function 'st_general_foreach':
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:1505:19: error: too many arguments to function 'func'; expected 0, have 4
┃        >  1505 |         retval = (*func)(key, curr_entry_ptr->record, arg, 0);
┃        >       |                  ~^~~~~~ ~~~
┃        > /build/source/3rdparty/edbee-lib/vendor/onig/st.c:1519:27: error: too many arguments to function 'func'; expected 0, have 4
┃        >  1519 |                 retval = (*func)(0, 0, arg, 1);
┃        >       |                          ~^~~~~~ ~
┃        > make[2]: *** [3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/build.make:1353: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/st.c.o] Error 1
┃        > make[1]: *** [CMakeFiles/Makefile2:452: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/all] Error 2
┃        > make: *** [Makefile:146: all] Error 2
┃        For full logs, run:
┃          nix log /nix/store/fhhmfpxppjzry8xqvm3a2jmwxm6xms6r-mudlet-4.19.1.drv
```

---

Computer crashed from OOM at 1600 packages

some 50+ gb downloaded

30 mins or so.

1 failure, unrelated.

Even on master my computer cannot do this
