From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: 0.48.1 aborts when dragging tabs on Wayland
Date: Thu, 30 Jul 2026 03:15:28 +0000
Message-ID: <547290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547290
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)
- Revision: `0954f7ee2f6bb3dc7d4e3d0d8bcb8fd4bde4cfc5`

### Describe the bug

The Nixpkgs `kitty` package at version 0.48.1 aborts under Wayland when
a tab drag begins. I reproduced it twice under Niri; both crashes were
deliberate libwayland `SIGABRT` failures with the same stack and error:

```text
listener function for opcode 2 of wl_surface is NULL
```

Kitty 0.48.1's drag-icon surface listener is missing handlers for the
Wayland v6 `preferred_buffer_scale` and `preferred_buffer_transform`
events. When the compositor sends opcode 2, libwayland aborts on the
null listener slot.

This is an upstream Kitty 0.48.1 regression rather than a NixOS-specific
implementation bug, but it is actionable in Nixpkgs because 0.48.1 is
currently packaged and upstream's merged fix is not yet part of a
regular Kitty release.

### Steps to reproduce

1. Install `pkgs.kitty` 0.48.1 on a Wayland session.
2. Open Kitty and create a second tab.
3. Drag a tab to reorder or detach it.
4. Kitty aborts and creates a coredump.

The issue also reproduces upstream with `kitty --config NONE`, so custom
Kitty configuration is not required.

### Expected behaviour

Dragging should reorder or detach the tab without terminating Kitty.

### Relevant log output

```console
Signal: 6 (ABRT) si_code: SI_TKILL
Executable: /nix/store/...-kitty-0.48.1/bin/.kitty-wrapped

#0  __pthread_kill_implementation
#1  raise
#2  abort
#3  wl_abort
#4  wl_closure_invoke
#5  dispatch_event
#6  wl_display_dispatch_queue_pending
#7  glfwRunMainLoop
#8  kitty main_loop
```

Two coredumps with this same stack were produced at
2026-07-29 21:35:50 CDT and 21:37:35 CDT.

### Additional context

- Nixpkgs introduced 0.48.1 in
  [#545201](https://github.com/NixOS/nixpkgs/pull/545201).
- Upstream report:
  [kitty#10284](https://github.com/kovidgoyal/kitty/issues/10284)
- Merged upstream fix:
  [kitty#10285](https://github.com/kovidgoyal/kitty/pull/10285)
- Patch commit:
  [16da6532](https://github.com/kovidgoyal/kitty/commit/16da6532f0237fcff8d13aa80280c1c434e792fd)

I locally appended that exact upstream patch to `pkgs.kitty` only when
`version == "0.48.1"`. The patched derivation built successfully with
Nix sandboxing, the full NixOS evaluation and formatting checks passed,
and after activation I manually confirmed that tab dragging works again
under Niri.

A small guarded backport of the upstream patch would prevent the crash
until Nixpkgs receives a fixed Kitty release.

### System metadata

```text
 - system: "x86_64-linux"
 - host os: Linux 7.1.4-zen1, NixOS, 26.11 (Zokor), 26.11.20260729.0954f7e
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.34.8
 - nixpkgs revision: 0954f7ee2f6bb3dc7d4e3d0d8bcb8fd4bde4cfc5
```

### Notify maintainers

@rvolosatovs @Luflosi @kashw2 @leiserfg

---

**Note for maintainers:** Please tag this issue in your pull request
description (for example, `Resolves #ISSUE`).

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I searched Nixpkgs issues and pull requests by the exact
      libwayland error, Wayland event, upstream issue/PR, fix SHA, and
      recent Kitty crash reports and found no duplicate.
- [x] I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I have read the Nixpkgs automation/AI policy and this report
      complies with it.

### Automation disclosure

OpenAI Codex using GPT-5.6 assisted with correlating the two coredumps,
locating the upstream regression and merged fix, validating the guarded
Nix backport, and drafting/submitting this issue. I reproduced the crash
twice and manually confirmed that the patched package restores tab
dragging.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547290
