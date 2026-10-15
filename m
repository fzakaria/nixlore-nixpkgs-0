From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cef-binary: libcef.so ships ~1.1 GB of debug info, dontStrip has no effect
Date: Thu, 15 Oct 2026 13:20:48 +0000
Message-ID: <574456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574456
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

`cef-binary` is 1.5 GB, almost all of it `Release/libcef.so` (1362 MiB), and most of that is debug info:

| section | size |
|---|---|
| `.debug_*` | ~1.1 GB |
| `.strtab` + `.symtab` | 181 MiB |
| `.text` | 197 MiB |

`dontStrip = true` has been there without a comment since `libcef` was added in 2018 (e22167a6f04f). It is also a no-op now: the fixup only strips the directories in `stripDebugList` (`lib`, `bin`, `libexec`, …), and CEF keeps its libraries in `Release/`.

graphite already strips CEF in its own override, and a review on #428206 asked whether this could be done in cef-binary instead.

### Proposal

```diff
-  dontStrip = true;
+  stripDebugList = [ "Release" ];
```

This is the usual debug-only strip (`strip -S`). It keeps the symbol table, so backtraces still have function names. On 152.0.6 x86_64-linux:

- `libcef.so`: 1362 → 435 MiB
- `libvk_swiftshader.so`: 14 → 5 MiB
- whole output: 1.5 GB → 443 MB

The RUNPATH, the added `libudev` NEEDED entry and the build ID are unchanged.

If the debug info is wanted, `separateDebugInfo = true` could move it to a `debug` output instead of dropping it.

### Affected packages

obs-studio (through `overrideAttrs`), bolt-launcher, linux-wallpaperengine, sable-desktop, and jetbrains.jcef → jetbrains-jdk → the JetBrains IDEs. graphite already strips; dyalog and wpsoffice ship their own CEF.

### Questions

- Was there a reason for `dontStrip`?
- Would a PR with `nixpkgs-review` results and a quick runtime check of each app above be welcome?

cc @puffnfresh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574456
