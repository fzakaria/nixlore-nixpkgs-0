From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setup.sh, bash: isELF & isMachO no longer works with bash 5.3, which affects some wrapper (e.g. wrapQtAppsHook)
Date: Fri, 08 Aug 2025 06:40:40 +0000
Message-ID: <431934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431934
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** this issue has been fixed in staging:
- https://github.com/NixOS/nixpkgs/pull/432097

Before the patch lands in master, a quick and dirty fix for the affected packages is to `export LANG=C` before the relevant phases. For example,
```nix
{
  # suppose `isELF` or `isMachO` is used in the `fixupPhase`
  preFixup = "export LANG=C";
  postFixup = "unset LANG";
}
```
### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After the recent bash update:
- https://github.com/NixOS/nixpkgs/pull/422619

... the `isMachO` helper function in setup.sh no longer works:
https://github.com/NixOS/nixpkgs/blob/7f306c35da8cd1852a05b16e5156d0afcf020bbf/pkgs/stdenv/generic/setup.sh#L527-L553

This in turn causes wrappers such as `libsForQt5.wrapQtAppsHook` to skip wrapping darwin binaries:
https://github.com/NixOS/nixpkgs/blob/7f306c35da8cd1852a05b16e5156d0afcf020bbf/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L86-L88

... which then causes Qt apps such as `djview` to fail on darwin:
```console
$ nix run --option system aarch64-darwin nixpkgs#djview -- -help
djview: Could not find the Qt platform plugin "cocoa" in ""
djview fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    48206 abort      nix run --option system aarch64-darwin nixpkgs#djview -- -help
```
### Steps to reproduce

To verify that it is indeed the bash upgrade which causes this regression:
- I re-added `bashNonInteractive` v5.2 (and readline v8.2) in this branch: https://github.com/bryango/nixpkgs/tree/bash
- Rebuilt the `djview` package with bash 5.2 by overriding its builder:
  ```console
  $ nix eval --impure --expr 'with import ./. {}; (djview.overrideAttrs { realBuilder = "${bashNonInteractive52}/bin/bash"; }).builder'
  "/nix/store/77lb54r9b2fzakiiivzlrgyq6qzlwdmg-bash-5.2p37/bin/bash"
  $ # ^ verify that the builder has changed to bash 5.2

  $ nix build --impure --expr 'with import ./. {}; djview.overrideAttrs { realBuilder = "${bashNonInteractive52}/bin/bash"; }' --print-build-logs
  ...
  djview> wrapping Qt applications in /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/bin /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/sbin /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/libexec /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/Applications
  djview> wrapping /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/bin/djview -> /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  djview> wrapping /nix/store/00zwg11dhyli3psixx54bk3af1kd3y70-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  ...
  ```
  We can see that the wrapper is correctly invoked and the binaries are properly wrapped.
- We can verify that the `djview` binary indeed executes correctly:
  ```console
  $ file ./result/bin/djview
  ./result/bin/djview: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
  
  $ ./result/bin/djview -help
  Usage: djview [options] [filename-or-url]
  Common options include:
   -help              Prints this message.
   -verbose           Prints all warning messages.
  ...
  ```
On the other hand, if we go back to `nixpkgs-unstable` (which is the parent of https://github.com/bryango/nixpkgs/tree/bash)
```
$ git rev-parse nixpkgs-unstable
a683adc19ff5228af548c6539dbc3440509bfed3 # 2025-08-05
```
- `djview` now fails with the `could not find plugin` error:
  ```console
  $ nix run --option system aarch64-darwin nixpkgs#djview -- -help
  djview: Could not find the Qt platform plugin "cocoa" in ""
  djview fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
  
  [1]    48206 abort      nix run --option system aarch64-darwin nixpkgs#djview -- -help
  ```
- Setting `preFixup = "set -x"` we can see that `isMachO` now fails on the MachO binary:
  ```console
  $ nix build --impure --expr 'with import ./. {}; djview.overrideAttrs { preFixup = "set -x"; }' --print-build-logs
  ...
  djview> +++ isMachO /nix/store/h80d3fbyxi8i091q51wc79lwk5w0plv2-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  djview> +++ local fn=/nix/store/h80d3fbyxi8i091q51wc79lwk5w0plv2-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  djview> +++ local fd
  djview> +++ local magic
  djview> +++ exec
  djview> +++ read -r -n 4 -u 10 magic
  djview> +++ exec
  djview> ++++ echo -ne '\xfe\xed\xfa\xcf'
  djview> +++ [[ ����
                      = ���� ]]
  djview> ++++ echo -ne '\xcf\xfa\xed\xfe'
  djview> +++ [[ ����
                      = ���� ]]
  djview> ++++ echo -ne '\xfe\xed\xfa\xce'
  djview> +++ [[ ����
                      = ���� ]]
  djview> ++++ echo -ne '\xce\xfa\xed\xfe'
  djview> +++ [[ ����
                      = ���� ]]
  djview> ++++ echo -ne '\xca\xfe\xba\xbe'
  djview> +++ [[ ����
                      = ���� ]]
  djview> ++++ echo -ne '\xbe\xba\xfe\xca'
  djview> +++ [[ ����
                      = ���� ]]
  djview> +++ return 1
  djview> +++ continue
  ...
  ```
  Nothing is actually wrapped.
- We can verify that the executable is indeed a MachO binary, but since it's not wrapped we have a broken package:
  ```
  $ file /nix/store/h80d3fbyxi8i091q51wc79lwk5w0plv2-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  /nix/store/h80d3fbyxi8i091q51wc79lwk5w0plv2-djview-4.12/Applications/djview.app/Contents/MacOS/djview: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
  
  $ /nix/store/h80d3fbyxi8i091q51wc79lwk5w0plv2-djview-4.12/Applications/djview.app/Contents/MacOS/djview
  djview: Could not find the Qt platform plugin "cocoa" in ""
  djview fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
  
  [1]    53247 abort
  ```
### Expected behaviour

`isMachO` correctly recognize a MachO binary

### System metadata
```console
$ nix run nixpkgs\#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: a683adc19ff5228af548c6539dbc3440509bfed3
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431934
