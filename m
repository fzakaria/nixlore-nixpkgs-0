From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: termite
Date: Fri, 29 May 2026 22:58:45 +0000
Message-ID: <525761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525761
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-unstable#termite`

Oddly enough, `nix build github:nixos/nixpkgs/nixos-unstable#vte` could not reproduce the build error.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/swlzk8d1yv5q32vajrpig4lykc8lxm5h-vte-0.84.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3s36jwcf7dhx4iyy2djxpyrln357jpwp-vte-0.84.0
         /nix/store/5xqi64kpw9wkl84xj0zc6a36jfabnfra-vte-0.84.0-devdoc
         /nix/store/w0fzzrddk6k8fd45zc1zp6w3jy5r604z-vte-0.84.0-dev
       Last 25 log lines:
       > ../src/vte.cc: In member function 'bool vte::terminal::Terminal::match_rowcol_to_offset(vte::grid::column_t, vte::grid::row_t, gsize*, gsize*, gsize*)':
       > ../src/vte.cc:1076:36: warning: unused variable 'c' [-Wunused-variable]
       >  1076 |                         auto const c = g_utf8_get_char (match_contents + offset);
       >       |                                    ^
       > ../src/vte.cc:1141:44: warning: variable '_sattr' set but not used [-Wunused-but-set-variable]
       >  1141 |                 struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                            ^~~~~~
       > ../src/vte.cc:1141:53: warning: variable '_eattr' set but not used [-Wunused-but-set-variable]
       >  1141 |                 struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                                     ^~~~~~
       > ../src/vte.cc: In member function 'bool vte::terminal::Terminal::match_check_pcre(pcre2_match_data_8*, pcre2_match_context_8*, const vte::base::Regex*, uint32_t, gsize, gsize, gsize, char**, gsize*, gsize*, gsize*, gsize*)':
       > ../src/vte.cc:1230:52: warning: variable '_sattr' set but not used [-Wunused-but-set-variable]
       >  1230 |                         struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                                    ^~~~~~
       > ../src/vte.cc:1230:61: warning: variable '_eattr' set but not used [-Wunused-but-set-variable]
       >  1230 |                         struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                                             ^~~~~~
       > ../src/vte.cc: In member function 'char* vte::terminal::Terminal::match_check_internal_pcre(vte::grid::column_t, vte::grid::row_t, const MatchRegex**, size_t*, size_t*)':
       > ../src/vte.cc:1341:52: warning: variable '_sattr' set but not used [-Wunused-but-set-variable]
       >  1341 |                         struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                                    ^~~~~~
       > ../src/vte.cc:1341:61: warning: variable '_eattr' set but not used [-Wunused-but-set-variable]
       >  1341 |                         struct _VteCharAttributes *_sattr, *_eattr;
       >       |                                                             ^~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/swlzk8d1yv5q32vajrpig4lykc8lxm5h-vte-0.84.0.drv
error: Cannot build '/nix/store/0mkm2zjdrz07d4pyc18205v0a89y3bg3-termite-15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h169lhhgkralnl6vhha2d3k40vmfvp5g-termite-15-terminfo
         /nix/store/m36r0mmlzqdqs9gwgh5qncs22d5pkdbw-termite-15

Specifically:

[55/256] Compiling C++ object src/libvte-2.91.so.0.8400.0.p/vtegtk.cc.o
FAILED: [code=1] src/libvte-2.91.so.0.8400.0.p/vtegtk.cc.o 
g++ -Isrc/libvte-2.91.so.0.8400.0.p -Isrc -I../src -I. -I.. -Isrc/vte -I../src/vte -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo-1.18.4-dev/include/cairo -I/nix/store/xxvp72sjvk902yd2z5>
In file included from /nix/store/q9ksx8c79jfj1cawwwzmpq3qapvpvab7-glib-2.88.1-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/q9ksx8c79jfj1cawwwzmpq3qapvpvab7-glib-2.88.1-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/q9ksx8c79jfj1cawwwzmpq3qapvpvab7-glib-2.88.1-dev/include/glib-2.0/glib.h:56,
                 from ../src/vtegtk.cc:44:
../src/vtegtk.cc: In function 'char* vte_terminal_get_selection(VteTerminal*)':
../src/vtegtk.cc:4362:59: error: 'to_integral' is not a member of 'vte'
 4362 |         return g_strdup (IMPL(terminal)->m_selection[vte::to_integral(vte::platform::ClipboardType::PRIMARY)]->str);
      |                                                           ^~~~~~~~~~~
/nix/store/q9ksx8c79jfj1cawwwzmpq3qapvpvab7-glib-2.88.1-dev/include/glib-2.0/glib/gstrfuncs.h:324:38: note: in definition of macro 'g_strdup'
  324 | #define g_strdup(x) g_strdup_inline (x)
      |                                      ^
```

### Additional context

This is pulled in by `environment.enableAllTerminfo = true;`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOwOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

@k0ral

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525761
