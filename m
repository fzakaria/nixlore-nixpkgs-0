From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: fix build with gcc15
Date: Tue, 02 Dec 2025 20:43:48 +0000
Message-ID: <467137.c3603889646@nixpkgs.nixlore.dev>
In-Reply-To: <467137@nixpkgs.nixlore.dev>
References: <467137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467137#issuecomment-3603889646
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something goes wrong on gcc14 with these patches (now it does not compile with `-std=gnu17` instead of `-std=gnu23` gcc15 uses by default).
Will try to find a solution so it builds on both without just adding `-std=gnu23`.

ofborg confirms:
https://logs.ofborg.org/?key=nixos/nixpkgs.467137&attempt_id=56247b59-4d8d-4a44-9ed4-ffc0ba3fabb9
```text
In file included from /build/ecl-24.5.10/src/c/ffi/libraries.d:69:
/build/ecl-24.5.10/build/ecl/internal.h:254:9: error: unknown type name 'bool'
  254 |         bool stepping;
      |         ^~~~
/build/ecl-24.5.10/build/ecl/internal.h:1:1: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
  +++ |+#include <stdbool.h>
    1 | /* -*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*- */
/build/ecl-24.5.10/build/ecl/internal.h:255:9: error: unknown type name 'bool'
  255 |         bool function_boundary_crossed;
      |         ^~~~
/build/ecl-24.5.10/build/ecl/internal.h:255:9: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
/build/ecl-24.5.10/build/ecl/internal.h:462:8: error: unknown type name 'bool'
  462 | extern bool _ecl_will_print_as_hash(cl_object o);
      |        ^~~~
/build/ecl-24.5.10/build/ecl/internal.h:462:8: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
/build/ecl-24.5.10/build/ecl/internal.h:491:8: error: unknown type name 'bool'
  491 | extern bool ecl_wild_string_p(cl_object item);
      |        ^~~~
/build/ecl-24.5.10/build/ecl/internal.h:491:8: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
In file included from /build/ecl-24.5.10/build/ecl/internal.h:704:
/build/ecl-24.5.10/build/ecl/threads.h:53:36: error: unknown type name 'bool'
   53 | ecl_mutex_init(ecl_mutex_t *mutex, bool recursive)
      |                                    ^~~~
```
