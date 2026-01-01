From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enscript: fix build with gcc15
Date: Thu, 01 Jan 2026 08:16:23 +0000
Message-ID: <475819.c3703403769@nixpkgs.nixlore.dev>
In-Reply-To: <475819@nixpkgs.nixlore.dev>
References: <475819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475819#issuecomment-3703403769
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475819`
Commit: [`e14c4a150b0cdf105072e55aec9300246f13d5b9`](https://github.com/NixOS/nixpkgs/commit/e14c4a150b0cdf105072e55aec9300246f13d5b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e14c4a150b0cdf105072e55aec9300246f13d5b9..pull/475819/head))
Merge: [`3eec475b591373e126c52ead1924d4e3775b597f`](https://github.com/NixOS/nixpkgs/commit/3eec475b591373e126c52ead1924d4e3775b597f)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/20635048028

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- foo2zjs
- foomatic-filters

  :white_check_mark: 1 package built:

- enscript

---

Error logs: `x86_64-linux`

foomatic-filters
<pre>pdf.c:76:34: error: passing argument 2 of &#x27;start_process&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
   76 |     kid3 = start_process(&quot;kid3&quot;, exec_kid3, (void *)cmd, NULL, NULL);
      |                                  ^~~~~~~~~
      |                                  |
      |                                  int (*)(FILE *, FILE *, void *)
In file included from pdf.c:27:
process.h:31:45: note: expected &#x27;int (*)(void)&#x27; but argument is of type &#x27;int (*)(FILE *, FILE *, void *)&#x27;
   31 | pid_t start_process(const char *name, int (*proc_func)(), void *user_arg, FILE **fdin, FILE **fdout);
      |                                       ~~~~~~^~~~~~~~~~~~
In file included from pdf.c:28:
renderer.h:28:5: note: &#x27;exec_kid3&#x27; declared here
   28 | int exec_kid3(FILE *in, FILE *out, void *user_arg);
      |     ^~~~~~~~~
pdf.c: In function &#x27;pdf_count_pages&#x27;:
pdf.c:58:5: warning: ignoring return value of &#x27;fread&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   58 |     fread(output, 1, 31, pd);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:397: foomatic_rip-pdf.o] Error 1
make[1]: Leaving directory &#x27;/build/foomatic-filters-4.0.17&#x27;
make: *** [Makefile:233: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- foo2zjs
- foomatic-filters

  :white_check_mark: 1 package built:

- enscript

---

Error logs: `aarch64-linux`

foomatic-filters
<pre>pdf.c:76:34: error: passing argument 2 of &#x27;start_process&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
   76 |     kid3 = start_process(&quot;kid3&quot;, exec_kid3, (void *)cmd, NULL, NULL);
      |                                  ^~~~~~~~~
      |                                  |
      |                                  int (*)(FILE *, FILE *, void *)
In file included from pdf.c:27:
process.h:31:45: note: expected &#x27;int (*)(void)&#x27; but argument is of type &#x27;int (*)(FILE *, FILE *, void *)&#x27;
   31 | pid_t start_process(const char *name, int (*proc_func)(), void *user_arg, FILE **fdin, FILE **fdout);
      |                                       ~~~~~~^~~~~~~~~~~~
In file included from pdf.c:28:
renderer.h:28:5: note: &#x27;exec_kid3&#x27; declared here
   28 | int exec_kid3(FILE *in, FILE *out, void *user_arg);
      |     ^~~~~~~~~
pdf.c: In function &#x27;pdf_count_pages&#x27;:
pdf.c:58:5: warning: ignoring return value of &#x27;fread&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   58 |     fread(output, 1, 31, pd);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:397: foomatic_rip-pdf.o] Error 1
make[1]: Leaving directory &#x27;/build/foomatic-filters-4.0.17&#x27;
make: *** [Makefile:233: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- enscript

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- enscript
