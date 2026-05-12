From: "st0ne" <st0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: auto-patchelf
Date: Tue, 12 May 2026 06:40:17 +0000
Message-ID: <519275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519275
X-GitHub-Login: st0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/nixpkgs-unstable#vscode

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/yl4s628rpa4yqvc3jwvalga7s7z1cd7y-vscode-1.119.0.drv'.
       Reason: builder failed with exit code 1.

Last 25 log lines:
> Traceback (most recent call last):
>   File "/nix/store/ylxhvhhmqblbjlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 608, in <module>
>     main()
>   File "/nix/store/ylxhvhhmqblbjlgqv8qdlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 461, in auto_patchelf
>     populate_cache(lib_dirs)
>   File "/nix/store/ylxhvhhmqblbjlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 183, in populate_cache
>     with open_elf(path) as elf:
>   File "/nix/store/h4nj8pgpyyg06yypnzh8baf5jv8bvz1k-python3-3.13.12-env/lib/python3.13/contextlib.py", line 141, in __enter__
>     return next(self.gen)
>   File "/nix/store/ylxhvhhmqblbjlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
>     yield ELFFile(stream)
>   File "/nix/store/h4nj8pgpyyg06yypnzh8baf5jv8bvz1k-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 88, in __init__
>     self._get_section_header_stringtable()
>   File "/nix/store/h4nj8pgpyyg06yypnzh8baf5jv8bvz1k-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 839, in _get_section_header_stringtable
>     return StringTableSection(
>             header=stringtable_section_header,
>             name='',
>             elffile=self)
>   File "/nix/store/h4nj8pgpyyg06yypnzh8baf5jv8bvz1k-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/sections.py", line 37, in __init__
>     header = struct_parse(self.structs.Elf_Chdr,
>                           self.stream,
>                           stream_pos=self['sh_offset'])
>   File "/nix/store/h4nj8pgpyyg06yypnzh8baf5jv8bvz1k-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py", line 42, in struct_parse
>     stream.seek(stream_pos)
> OSError: [Errno 22] Invalid argument
```
### Additional context

Root cause: `auto-patchelf` (2024-08-14) catches only `ELFError` in `populate_cache`:
```python
# pkgs/build-support/auto-patchelf.py, around line 183
try:
    with open_elf(path) as elf:
        ...
except ELFError:
    pass  # Not an ELF file in the right format
```
VS Code ≥ 1.118 ships binaries with ZSTD-compressed ELF sections (SHF_COMPRESSED).
When pyelftools tries to parse the section header string table it calls stream.seek(sh_offset),
which raises OSError: [Errno 22] Invalid argument instead of ELFError for compressed sections.
The exception propagates uncaught and aborts the entire build.

Minimal fix (one line change in pkgs/build-support/auto-patchelf.py):
except (ELFError, OSError):
    pass

This is consistent with the existing intent: skip files that cannot be parsed as ELF.

Workaround applied in downstream flake until this is fixed upstream:
```
overlays = [
  (final: prev: {
    auto-patchelf = prev.auto-patchelf.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        sed -i 's/except ELFError:/except (ELFError, OSError):/g' \
          $out/bin/auto-patchelf
      '';
    });
  })
];
```
Affected packages confirmed: vscode 1.118.1 and 1.119.0 on x86_64-linux.
Other packages shipping ZSTD-compressed ELF binaries may be affected as well.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.83, NixOS, 25.11 (Xantusia), 25.11.20260425.a4bf066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/5q0lq2rk5m6nm4ihwpsxas1zl12ny5jh-source`
```
### Notify maintainers

@Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519275
