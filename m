From: "0x2640" <0x2640@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xfce4-i3-workspaces-plugin
Date: Wed, 07 Jan 2026 03:47:32 +0000
Message-ID: <477621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477621
X-GitHub-Login: 0x2640
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build xfce4-i3-workspaces-plugin, and it will fail

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318388729

### Relevant log output
```console
error: Cannot build '/nix/store/43sl5qrjp0qnwpgi5if71464a88f12ic-xfce4-i3-workspaces-plugin-1.4.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ia7q5bi8m3f5v6sbpgnvqs15w9khr7zi-xfce4-i3-workspaces-plugin-1.4.2
       Last 25 log lines:
       >       |                         ^~~~~~~~~~~~~~~~~~~
       > i3w-plugin.c:514:5: error: too many arguments to function 'free_outputs'; expected 0, have 1
       >   514 |     free_outputs(outputs);
       >       |     ^~~~~~~~~~~~ ~~~~~~~
       > In file included from i3w-plugin.h:23,
       >                  from i3w-plugin.c:29:
       > i3w-multi-monitor-utils.h:35:6: note: declared here
       >    35 | void free_outputs();
       >       |      ^~~~~~~~~~~~
       > i3w-plugin.c: In function 'strip_workspace_numbers':
       > i3w-plugin.c:581:16: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [-Wsign-compare]
       >   581 |     if (offset < len)
       >       |                ^
       > i3w-plugin.c: At top level:
       > i3w-plugin.c:79:1: warning: 'on_workspace_created' declared 'static' but never defined [-Wunused-function]
       >    79 | on_workspace_created(gpointer data);
       >       | ^~~~~~~~~~~~~~~~~~~~
       > i3w-plugin.c:81:1: warning: 'on_workspace_destroyed' declared 'static' but never defined [-Wunused-function]
       >    81 | on_workspace_destroyed(gpointer data);
       >       | ^~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [Makefile:595: libi3workspaces_la-i3w-plugin.lo] Error 1
       > make[2]: Leaving directory '/build/source/panel-plugin'
       > make[1]: *** [Makefile:479: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:411: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

@berbiche @bobby285271 @romildo @muscaln

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477621
