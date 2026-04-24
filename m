From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mate: Caja right-click menu missing "Extract Here" for archive files
Date: Fri, 24 Apr 2026 05:59:08 +0000
Message-ID: <513001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513001
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The MATE desktop module installs `engrampa` and `atril` as standalone packages but does not pass them to `caja-with-extensions`. Since both packages ship Caja extensions (`libcaja-engrampa.so` and `libatril-properties-page.so`), and `caja-with-extensions` hardcodes `CAJA_EXTENSION_DIRS` to only include the paths of its `selectedExtensions`, these extensions are never loaded by Caja at runtime.

The most visible symptom is that **right-clicking an archive file in Caja no longer shows "Extract Here"**, "Extract To...", or "Compress..." context menu options.

### Steps to reproduce

1. Install NixOS with `services.xserver.desktopManager.mate.enable = true` (no extra configuration)
2. Open Caja file manager
3. Right-click on a `.zip` (or other archive) file
4. Observe that "Extract Here", "Extract To...", and "Compress..." options are missing from the context menu

### Expected behaviour

The right-click context menu should show Engrampa archive operations on archive files.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

### Root cause

This was introduced in commit [`c87f6b55911a`](https://github.com/NixOS/nixpkgs/commit/c87f6b55911a) ("mate: Install caja-with-extensions by default"), part of PR [#289062](https://github.com/NixOS/nixpkgs/pull/289062) (MATE 1.28), merged 2024-03-16. First affected release: NixOS 24.05.

**Before** that commit, the MATE module used plain `caja` (not `caja-with-extensions`) and set a session variable pointing to the system profile path:

```nix
# Let caja find extensions
environment.sessionVariables.CAJA_EXTENSION_DIRS = [ "${config.system.path}/lib/caja/extensions-2.0" ];
```

This resolved to `/run/current-system/sw/lib/caja/extensions-2.0/`, which contains symlinks to Caja extensions from **all** installed packages — including `libcaja-engrampa.so` from engrampa and `libatril-properties-page.so` from atril. This catch-all approach meant everything worked regardless of which packages provided extensions.

**The commit** switched to `caja-with-extensions` and removed the session variable. `caja-with-extensions` sets `CAJA_EXTENSION_DIRS` in its wrapper to only the store paths of its explicit `selectedExtensions`. By default, `selectedExtensions` only contains `caja-extensions`. Engrampa and atril are installed separately in `environment.systemPackages` but are never passed as extensions. The resulting wrapper contains:

```
CAJA_EXTENSION_DIRS=/nix/store/...-caja-extensions-1.28.0/lib/caja/extensions-2.0
```

But the engrampa Caja extension lives at a different, unlisted store path:

```
/nix/store/...-engrampa-1.28.2/lib/caja/extensions-2.0/libcaja-engrampa.so
```

This appears to be an unintentional oversight rather than a deliberate change — the PR had no review discussion about this removal, both packages are still installed in the MATE module, and the NixOS MATE test doesn't cover extension loading so the regression wasn't caught.

### Workaround

Add to `configuration.nix`:

```nix
services.xserver.desktopManager.mate.extraCajaExtensions = [ pkgs.engrampa pkgs.atril ];
```

Then `sudo nixos-rebuild switch` and restart Caja or log out/in.

### Suggested fix

The MATE module should include `engrampa` and `atril` in the extensions passed to `caja-with-extensions` in `mate.nix`:

```nix
(caja-with-extensions.override {
  extensions = [ engrampa atril ] ++ cfg.extraCajaExtensions;
})
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 26.05 (Yarara), 26.05pre972949.6201e203d095`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zx6yrbm889frfnnb583vhh5zm2bccial-nixos/nixos`

### Notify maintainers

@bobby285271 
@romildo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513001
