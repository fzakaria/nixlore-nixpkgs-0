From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.options.showDefs: Formatting large invalid option values can exhaust evaluator memory
Date: Thu, 12 Nov 2026 17:58:24 +0000
Message-ID: <587286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587286
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a large attribute set is provided as an invalid NixOS option value, error message formatting can consume multiple GiB of memory and cause the Nix evaluator to be OOM-killed instead of reporting the configuration error.

One example I found was me accidentally placing `pkgs.texlive` in `environment.systemPackages`. `pkgs.texlive` is an attribute set of TeX Live packages, not a derivation.

I have also reproduced this directly through `lib.options.showDefs`.

## To reproduce:

Created `reproduce.nix`
```nix
let
  pkgs = import <nixpkgs> {};
in
  pkgs.lib.options.showDefs [
    {
      file = "reproduce.nix";
      value = pkgs.texlive;
    }
  ]
```
I evaluated these tests with memory limits because of system wide OOM (it has actually caused a system wide OOM before).
```bash
systemd-run --user --scope -p MemoryMax=1G \
  nix-instantiate --eval --strict --raw reproduce.nix
```
### What actually happened

The evaluator is OOM-killed.

systemd journal:
```text
The kernel OOM killer killed some processes in this unit.
Failed with result 'oom-kill'.
Consumed 17.897s CPU time over 10.023s wall clock time, 1G memory peak.
```
when evaluating a minimal NixOS configuration containing:
```nix
environment.systemPackages = [ pkgs.texlive ];
```
This also caused an OOM at a set 4 GiB memory limit while evaluating `config.system.path`.

Well, Nix should have reported the invalid option value without consuming excessive memory.

For large attribute sets, a more summarized diagnostic is preferred instead of recursively trying to format the entire value.

## Investigation

`lib.options.showDefs` calls `lib.generators.toPretty` on the result of `lib.generators.withRecursion` with `depthLimit = 10`.

It then splits the resulting string and retains only the first five lines.

While the recursion depth is limited here, the number of attributes (texlive had 4769 top-level attributes) traversed is not.

Large, nested attribute sets may require considerable evaluation and string construction for an error message that displays only a few lines.

## Experimental Results I got

| Test | Result |
|---|---|
| Original `showDefs` on `pkgs.texlive` | OOM at 1 GiB |
| `toPretty` with recursion depth 2 | OOM at 512 MiB |
| `toPretty` with recursion depth 1 | around 119 MiB |
| Modified `showDefs` with recursion depth 1 | around 122 MiB |
| `showDefs` with large top-level attribute sets properly summarized | around 100 MiB |
| Bounded recursive preview (depth 3, maximum 8 attributes/list elements per level) | around 101 MiB |

This bounded-preview prototype also successfully handles `{ nested = pkgs.texlive; }` and keeps the readable formatting for ordinary small attribute sets.

The bounded test ran as a standalone prototype, not as an integrated patch to NixOS.

### Environment

NixOS: 26.05

Nix: 2.34.8

Nixpkgs revision: `1bc55b9def81`

RAM: around 16 GiB

Swap: none

All reproductions were run inside systemd scopes with proper memory limits.

### Possible Solution

We can introduce bounded diagnostic formatting that limits both recursion depth and the number of attributes traversed, instead of relying on recursion depth alone here.

Locally I have tested two approaches using the solutions i mentioned and I would be very very interested in contributing a regression test and a fix here.

Also another thing I am only showing excessive evaluation memory here and not a memory leak. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587286
