From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 09:03:50 +0000
Message-ID: <502310.rc3655759627@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655759627
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap-text-verifier/src/main.c b/pkgs/by-name/li/libcap-text-verifier/src/main.c
> @@ -0,0 +1,35 @@
> +/**
> + * Adapted from `man cap_from_text`
> + * https://git.kernel.org/pub/scm/libs/libcap/libcap.git/tree/doc/cap_from_text.3?id=e1e79bcbaec103c074dd4d501692ef8ff41d75ae
> + */
> +

built on `x86_64-linux` and `aarch64-linux`
Some quick testing all looking good (`x86_64-linux)`:

valgrind
```
$ valgrind -- ./libcap-text-verifier cap_setuid+ep
==8328== Memcheck, a memory error detector
==8328== Copyright (C) 2002-2024, and GNU GPL'd, by Julian Seward et al.
==8328== Using Valgrind-3.26.0 and LibVEX; rerun with -h for copyright info
==8328== Command: ./libcap-text-verifier cap_setuid+ep
==8328==
caps_to_text() returned "cap_setuid=ep"
==8328==
==8328== HEAP SUMMARY:
==8328==     in use at exit: 0 bytes in 0 blocks
==8328==   total heap usage: 4 allocs, 4 frees, 1,336 bytes allocated
==8328==
==8328== All heap blocks were freed -- no leaks are possible
==8328==
==8328== For lists of detected and suppressed errors, rerun with: -s
==8328== ERROR SUMMARY: 0 errors from 0 contexts (suppressed: 0 from 0)
```
`cc main.c -Werror -fsanitize=address -o libcap-text-verifier -lcap` passes with both clang and gcc.
`pkgsMusl.libcap-text-verifier` and `pkgsCross.aarch64-multiplatform.libcap-text-verifier` both build
