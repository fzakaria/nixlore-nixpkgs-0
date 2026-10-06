From: "assawalhy" <assawalhy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: fix Darwin wrapper bypass
Date: Tue, 06 Oct 2026 10:27:54 +0000
Message-ID: <532084.c6014308226@nixpkgs.nixlore.dev>
In-Reply-To: <532084@nixpkgs.nixlore.dev>
References: <532084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084#issuecomment-6014308226
X-GitHub-Login: assawalhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the Linux counterpart of the `EIO`/`EPIPE` stdout fix in this PR — filed as #570831.

This isn't Darwin-specific. The same crash reproduces on `x86_64-linux` with `discord-1.0.156`, and the Linux wrapper in `linux.nix` has no equivalent of the `--run '[ -t 1 ] || exec > /dev/null 2>&1'` line you added to `darwin.nix`:

```console
$ Discord | head -0        # reader exits immediately, closing the pipe
Exception ignored on flushing sys.stdout:
BrokenPipeError: [Errno 32] Broken pipe
$ echo $?
120                        # dead in 0s, with the "write EPIPE" modal dialog
```

A/B'd the same guard on the Linux wrapper (`PIPESTATUS[0]`, `124` = survived):

| wrapper | result |
|---|---|
| stock Linux | `rc=120` after 0s — crashed |
| + `[ -t 1 ] \|\| exec > /dev/null 2>&1` | `rc=124` after 14s — survived |

One detail that may be worth keeping in mind if this ever moves to `linux.nix`: patching only the final `exec -a "$0" …` line does **not** work. `disable-breaking-updates.py` and `discord-stage-modules` run before that exec and inherit the same broken stdout — the Python one dies first with its own `BrokenPipeError`, before Electron starts. A `--run` guard is injected ahead of all of them, which is why it's the right insertion point.

Happy to open a follow-up PR for the Linux side (or add it here) if you'd prefer not to carry it in this one — this PR's Darwin scope seemed deliberate, with the updater/ShipIt work alongside it.
