From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 07 Jul 2026 16:53:55 +0000
Message-ID: <535735.c4906254292@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4906254292
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some of the changes since opening of the PR:

### Memory safety and hardening of the note reader

- Note-name bounds check (June 30, from nh2's review): the memcmp of the 6-byte "NixOS" owner name happened before any check that those bytes lie inside the segment. The name read is now bounds-checked like the descriptor, and the parser invariant is documented.
- PT_LOAD coverage gate (July 2): the reader only dereferences PT_NOTE segments fully covered by a PT_LOAD. A spec-legal note outside any loaded segment (possible with post-processing tools) would previously have faulted; stock glibc never reads such segments, and now neither do we. The comparisons are written subtraction-style so inconsistent headers can't wrap the arithmetic.
- 32-bit overflow fix (July 3): the descriptor bounds check used desc + n_descsz pointer addition, which on 32-bit targets can wrap an untrusted n_descsz back into range. It now compares via a subtraction-derived offset that provably can't overflow.
- No heap across signalling calls (July 2): _dl_lookup_nixos_cache used to __strdup the path list, and the = branch preallocated realname — both leaked if open_verify or decompose_rpath took the longjmp error path. The lookup now returns a pointer into the mapped note, the :-separated list is walked in place with a stack buffer, and realname is only duplicated after a successful open, mirroring the ld.so.cache code path.

### Semantic correctness

- RUNPATH stability guard (July 2-3): if a binary's RUNPATH contains empty or relative components (which resolve against the caller's current directory at run time), the note is ignored entirely, so current-directory search ordering is preserved. The verdict is cached in a new l_nixos_runpath_stable tri-state field on link_map, because re-deriving it after open_path marks fully-nonexistent RUNPATH dirs dead would wrongly flip the verdict.
- Runtime-populated directory precedence (July 3-6, paired with the patchelf side): directories the writer couldn't resolve at build time — empty, relative, or absent in the sandbox like /run/opengl-driver/lib — are recorded as ? search hints that the loader still searches at run time, so a note's exact entry from a later RUNPATH directory can never bypass an earlier runtime-populated one. The glibc reader half was already there; patchelf 0.19.1 (released yesterday) made the writer emit the hints, letting us drop the two vendored patches.

### Observability and review-driven clarity

- LD_DEBUG=libs now prints trying cached file=<path> when the loader tries a note's exact entry, and the test asserts the note is named as the source (July 2).
- The descriptor-format comments were rewritten after nh2's questions: the note ends in two NULs, the second being the zero-length needed-name sentinel the parser checks at entries[0], which is also why descsz > 2 is required (July 3-6).
- Today: l0b0's style nit (read -r -d '') folded into the glibc commit and pushed (a9dfdcc0c19f).

(generated with the help of Claude Code Fable)

I think this is ready for the staging round, I'll do more fixes there if we hit any regressions.
