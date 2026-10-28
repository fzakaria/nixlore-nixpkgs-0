From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kime: 3.1.1 -> 3.2.0
Date: Wed, 28 Oct 2026 11:18:19 +0000
Message-ID: <577828.c6467604120@nixpkgs.nixlore.dev>
In-Reply-To: <577828@nixpkgs.nixlore.dev>
References: <577828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577828#issuecomment-6467604120
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local backport testing completed on x86_64-linux / NixOS 26.05 at e4a4f248edaa585e9dfeb2e592fd4cca74c8d9d8.

Results:

- The unmodified default `kime` package builds successfully. All 84 Cargo tests pass (0 failures), and the install check reports `kime 3.2.0`.
- Qt5 native Hangul input passes with the exact default package: the kime input-context plugin is loaded and commits `한글 `.
- The Qt5 and Qt6 frontends build together using the PR's mixed-Qt configuration, reusing the engine from the successfully built default package. Both pass native Hangul input tests; the final Qt5 and Qt6 checks also verify the mapped plugin path. This was a frontend component build, not a completed full `withQt6 = true` package build.
- The candidate window opens successfully and exits normally on Escape.
- GTK3 commits the expected Hangul text, but emits Pango cursor-position critical diagnostics.
- GTK4 passes 6/9 runtime cases. Return and Tab are swallowed, and reset from a commit callback causes repeated commits. With fatal diagnostics enabled, it aborts on the invalid `button-press-event` signal hookup before input testing.

The relevant upstream GTK3/GTK4 implementation files are byte-for-byte identical between v3.1.1 and v3.2.0, so these GTK findings are consistent with inherited issues rather than a new GTK source regression in this backport. As a control, applying two existing local GTK4 fixes (signal handling and commit/reset handling) against the exact PR engine makes all 9 cases pass with fatal critical diagnostics. Those fixes are not included in this PR.

Runtime tests used isolated X11/Xvfb displays with native keyboard events. Interactive Wayland behavior and a complete Hanja selection flow were not tested. Testing is complete within this scope
