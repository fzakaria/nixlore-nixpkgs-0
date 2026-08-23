From: "GeekDuanLian" <GeekDuanLian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gavin-bc: dc symlink is created with mode 0700 on Darwin
Date: Sun, 23 Aug 2026 11:49:27 +0000
Message-ID: <555720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555720
X-GitHub-Login: GeekDuanLian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

On Darwin, `gavin-bc` 7.1.0 installs the `bin/dc` symlink with mode `0700`.

For a package installed in the Nix store, the resulting symlink is owned by `root:wheel`:
```text
lrwx------ root wheel ... /nix/store/...-gavin-bc-7.1.0/bin/dc -> bc
```
As a result, non-root users cannot read the symlink:
```console
$ readlink /nix/store/...-gavin-bc-7.1.0/bin/dc
readlink: /nix/store/...-gavin-bc-7.1.0/bin/dc: Permission denied
```
while reading it as root works correctly:
```console
$ sudo readlink /nix/store/...-gavin-bc-7.1.0/bin/dc
bc
```
This also breaks Nix operations that need to serialize the store path. For example, `nix copy` fails when it reaches `gavin-bc`:
```text
error: reading symbolic link "/nix/store/...-gavin-bc-7.1.0/bin/dc": Permission denied
```
Other store paths in the same closure can be serialized and copied normally.

The `dc -> bc` symlink itself is correct. The problem is specifically its mode on Darwin.

### Steps to reproduce

1. On macOS, build `gavin-bc`:

   ```console
   nix build nixpkgs#gavin-bc
   ```
2. Inspect the `dc` symlink:

   ```console
   ls -l result/bin/dc
   ```
   The symlink is created with permissions equivalent to:

   ```text
   lrwx------ ... dc -> bc
   ```
3. Obtain the actual store path and try reading the symlink as an ordinary user:

   ```console
   p="$(nix path-info nixpkgs#gavin-bc)"
   readlink "$p/bin/dc"
   ```
   When the store path is owned by `root`, this fails with `Permission denied`.

4. Reading the same link as root succeeds:

   ```console
   $ sudo readlink "$p/bin/dc"
   bc
   ```
5. The problem can also be reproduced by trying to serialize the store path:

   ```console
   nix-store --dump "$p" >/dev/null
   ```
   This fails for an ordinary user when Nix attempts to read `bin/dc`.

6. Similarly, if a closure containing `gavin-bc` is copied to another Nix store:

   ```console
   nix copy --to ssh://user@host ./result
   ```
   the operation eventually fails with:

   ```text
   error: reading symbolic link "/nix/store/...-gavin-bc-7.1.0/bin/dc": Permission denied
   ```
### Expected behaviour

`bin/dc` should be readable by ordinary users, like other symlinks in Nix store paths.

For example, it could have mode `0555` or `0755` on Darwin:
```text
lrwxr-xr-x ... dc -> bc
```
An ordinary user should be able to run:
```console
$ readlink /nix/store/...-gavin-bc-7.1.0/bin/dc
bc
```
and Nix should be able to serialize and copy the store path without requiring root privileges.

### Screenshots

_No response_

### Relevant log output
```console
$ ls -l /nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc
lrwx------ root wheel ... /nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc -> bc

$ readlink /nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc
readlink: /nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc: Permission denied

$ sudo readlink /nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc
bc

$ nix copy --to ssh://user@host ./result
error: reading symbolic link "/nix/store/48pcyqxywyw4nvnr903daa8cxg8p19zi-gavin-bc-7.1.0/bin/dc": Permission denied
```
### Additional context

The likely cause is upstream `scripts/safe-install.sh`.

In `gavin-bc` 7.1.0 it sets:
```sh
umask 077
```
and then creates symlinks with:
```sh
if test "$symlink" ; then
    ln -s "$src" "$tmp"
else
    cat < "$src" > "$tmp"
    chmod "$mode" "$tmp"
fi
```
Therefore the symlink is created while `umask 077` is active. Unlike the regular-file branch, the symlink branch does not subsequently apply the requested mode.

This is mostly invisible on systems where symlink permission bits are ignored, but Darwin stores and enforces symlink permissions, resulting in an inaccessible `0700` symlink once the Nix store path is owned by root.

### Possible fixes

A simple downstream fix in nixpkgs would be to correct the symlink permissions after installation on Darwin, for example:
```nix
postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
  chmod -h 555 "$out/bin/dc"
'';
```
Alternatively, this could be fixed upstream by using a less restrictive umask specifically when creating symlinks, for example:
```sh
if test "$symlink" ; then
    (
        umask 022
        ln -s "$src" "$tmp"
    )
else
    ...
fi
```
The upstream fix would also prevent the same problem for any other symlinks created by this installation helper.

### Temporary workaround

For an existing Nix store path, changing only the symlink mode works around the problem:
```console
$ sudo chmod -h 555 /nix/store/...-gavin-bc-7.1.0/bin/dc
```
After this, `readlink`, `nix-store --dump`, and `nix copy` work for ordinary users.

A local nixpkgs overlay can apply the same workaround:
```nix
(final: prev: {
  gavin-bc = prev.gavin-bc.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      chmod -h 555 "$out/bin/dc"
    '';
  });
})
```
### Automation/AI disclosure

This issue report was drafted with assistance from ChatGPT (GPT-5.6 Sol). I manually reviewed and verified the technical content before submission.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.9`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.9) 2.34.8`
 - nixpkgs: `/nix/store/xk2kl6xaj4dp0rdnk6p32nrwhkxmi7vp-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@delafthi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555720
