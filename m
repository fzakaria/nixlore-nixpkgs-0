From: "kortschak" <kortschak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime-qt: build PATH baked into the wrapper, bloating the runtime closure
Date: Sat, 28 Nov 2026 06:43:48 +0000
Message-ID: <594461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594461
X-GitHub-Login: kortschak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`backintime-qt`'s `preFixup` ends three `--prefix PATH` values with `:$PATH`, inside double quotes and unescaped:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/backintime-qt/package.nix#L81-L107

```nix
preFixup = ''
  wrapQtApp "$out/bin/backintime-qt" \
    --prefix PATH : "${lib.getBin backintime-common}/bin:$PATH" \
    --prefix PATH : "${diffProgram}:$PATH"
  ...
  wrapProgram "$out/bin/backintime-qt_polkit" \
    --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
'';
```

`preFixup` runs in the builder, so bash expands `$PATH` there. The value handed to `makeWrapper` becomes the intended directory followed by the entire stdenv build `PATH`, and that gets baked into the wrapper.

Mentioning `$PATH` is redundant as well as harmful: `makeWrapper --prefix` already prepends to whatever `PATH` the process inherits at runtime.

There are two consequences to this:

1. **Runtime closure.** Every store path on the build `PATH` becomes a runtime dependency, including the compiler toolchain. The closure is 2.5 GiB; dropping `:$PATH` takes it to 2.1 GiB and removes `gcc`, `binutils`, `patchelf`, `gnumake`, `lndir` and `asciidoctor` from it. Only `libgcc` and `gcc-lib` remain, which are legitimate.
2. **Runtime environment.** The application runs with roughly 140 junk `PATH` entries, duplicated, because each of the two `--prefix PATH` calls on `backintime-qt` contributes its own copy of the build `PATH`.

The second is user-visible. Back In Time probes for a crontab binary with `which` at startup; on a machine without cron the failure message prints the search path, which is a 4.5 KB wall of store paths including `gcc-wrapper`, `binutils`, `patchelf`, `gnumake`, `asciidoctor` and the rest of stdenv.


### Steps to reproduce

1. Build the package:

   ```console
   $ nix build nixpkgs#backintime-qt
   ```

2. Observe the closure size:

   ```console
   $ nix path-info -Sh ./result
   /nix/store/...-backintime-qt-1.6.1      2.5 GiB
   ```

3. Observe the build toolchain in the runtime closure — eight paths here:

   ```console
   $ nix path-info -r ./result | grep -E 'patchelf|gnumake|binutils-2\.|asciidoctor'
   /nix/store/...-binutils-2.46-lib
   /nix/store/...-binutils-2.46
   /nix/store/...-gnumake-4.4.1
   /nix/store/...-ruby3.4-asciidoctor-2.0.26
   /nix/store/...-ruby3.4-asciidoctor-pdf-2.3.24
   /nix/store/...-asciidoctor-2.0.26
   /nix/store/...-asciidoctor-2.0.26
   /nix/store/...-patchelf-0.15.2
   ```

4. Observe the baked values in the wrapper. Note these are in the inner wrapper:
   `bin/backintime-qt` is the Qt wrapper and sets only `QT_PLUGIN_PATH`,
   `NIXPKGS_QT6_QML_IMPORT_PATH` and `XDG_DATA_DIRS`, while the `PATH` values live in
   `bin/.backintime-qt-wrapped_`.

   ```console
   $ grep -ac gnumake ./result/bin/.backintime-qt-wrapped_
   3
   ```

   Each of the two embedded `--prefix PATH` values is 70 entries long and ends at
   `…-file-5.47/bin`, the last entry of the stdenv build `PATH`.

5. Confirm the cause with the `fixed` output of the reproducer flake below, which
   overrides `preFixup` to strip the suffix. Repeating steps 2 to 4 against it gives
   2.1 GiB, no toolchain paths, and `grep -ac gnumake` returning 0.

---

Compare the minimal repro with:

```console
$ nix path-info -Sh $(nix build .#affected --no-link --print-out-paths)
$ nix path-info -Sh $(nix build .#fixed    --no-link --print-out-paths)
```

Both outputs of the reproducer flake were built and measured; the quoted figures come from that.


### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/7dcdd87373d72e7a2173e4db02e20d3d7f495cfd";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        # nix build .#affected -> 2.5 GiB closure, build toolchain included
        affected = pkgs.backintime-qt;

        # nix build .#fixed    -> 2.1 GiB closure, toolchain gone
        fixed = pkgs.backintime-qt.overrideAttrs (old: {
          preFixup = builtins.replaceStrings [ '':$PATH"'' ] [ ''"'' ] old.preFixup;
        });
      };
    };
}
```

### Expected behaviour

The wrapper should prepend only the directories the package needs (`backintime-common`, the diff program, and `polkit` for the polkit helper) and the runtime closure should not contain the build toolchain.


### Screenshots

_No response_

### Relevant log output

```console
$ nix build nixpkgs#backintime-qt --no-link --print-out-paths
/nix/store/3p70i20vpfnxi0dpn6yz7z2q2qgbnwd0-backintime-qt-1.6.1

$ nix path-info -Sh /nix/store/3p70i20vpfnxi0dpn6yz7z2q2qgbnwd0-backintime-qt-1.6.1
/nix/store/3p70i20vpfnxi0dpn6yz7z2q2qgbnwd0-backintime-qt-1.6.1    2.5 GiB

$ nix path-info -r /nix/store/3p70i20vpfnxi0dpn6yz7z2q2qgbnwd0-backintime-qt-1.6.1 \
    | grep -E 'patchelf|gnumake|binutils-2\.|asciidoctor'
/nix/store/syxzf7s3381x9jcjq2g9sl9n8clcbv4x-binutils-2.46-lib
/nix/store/3cxvp1557n7hyz4imh2rhkyl64zl7vlw-binutils-2.46
/nix/store/2j53g1z8k3p41x7nzdayl7x5l2ffrc9g-gnumake-4.4.1
/nix/store/dpp7sfl5znyfgxpcriybdvrd3rb120mx-ruby3.4-asciidoctor-2.0.26
/nix/store/lxvgn09kd8z3wrqjxlyjgkwmi9xxfqxr-ruby3.4-asciidoctor-pdf-2.3.24
/nix/store/dp1pc5qxj2f293qc80wnhp0gbhcvfx1k-asciidoctor-2.0.26
/nix/store/ai27c2bh18pj3p44f58d2cnzmdkj3x0f-asciidoctor-2.0.26
/nix/store/x898d3snba2jxv6bjim55xyhayqsmdxn-patchelf-0.15.2

$ grep -ac gnumake /nix/store/3p70i20vpfnxi0dpn6yz7z2q2qgbnwd0-backintime-qt-1.6.1/bin/.backintime-qt-wrapped_
3

# same three commands against the `fixed` output of the reproducer flake
/nix/store/cnxpl6drywi2y718vlqah97p9dvshj1i-backintime-qt-1.6.1    2.1 GiB
(no matching paths)
0
```

### Additional context

Suggested fix: drop `:$PATH` from all three values:

```diff
   preFixup = ''
     wrapQtApp "$out/bin/backintime-qt" \
-      --prefix PATH : "${lib.getBin backintime-common}/bin:$PATH" \
-      --prefix PATH : "${diffProgram}:$PATH"
+      --prefix PATH : "${lib.getBin backintime-common}/bin" \
+      --prefix PATH : "${diffProgram}"
 ...
     wrapProgram "$out/bin/backintime-qt_polkit" \
-      --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
+      --prefix PATH : "${lib.getBin polkit}/bin"
   '';
```

Verified locally by overriding `preFixup`: the closure drops from 2.5 GiB to 2.1 GiB, `binutils`, `patchelf`, `gnumake`, `asciidoctor` and `lndir` leave the runtime closure, and `backintime-common`, the diff program and `polkit` are all still on the respective wrappers' `PATH`.

This does not look like an established idiom. Across all of nixpkgs the pattern `--prefix PATH : "…:$PATH"` occurs four times in two files: three in `backintime-qt/package.nix` and one in [`carddav-util/package.nix:44`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/carddav-util/package.nix#L44), which looks like the same mistake and could be fixed in the same pull request. The sibling `backintime-common` gets it right, using `--prefix PATH : ${apps}` with no `$PATH` (`package.nix:91`).

Reported against stable 26.05, but still present on `master` at the time of writing. All three lines are unchanged there.

## Local workaround

Applied in `flake.nix` as an overlay on `backintime-qt`:

```nix
preFixup = builtins.replaceStrings
  [ '':''${PATH}"'' '':$PATH"'' ] [ ''"'' ''"'' ] old.preFixup;
```

Both spellings are matched so the override keeps working if upstream switches to `${PATH}`. Drop it once the nixpkgs fix lands — at that point `replaceStrings` finds nothing and silently becomes a no-op, so it fails safe rather than breaking the build.

The analysis of the report was done in conjunction with Claude. I have gone through the output and made edits for clarity and confirmed the behaviour, including verifying the local fix works as stated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.20261102.7dcdd87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2xl4y8v0mpkqbvxdra2c0ci02w8mczyy-source`


### Notify maintainers

@stephen-huan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594461
