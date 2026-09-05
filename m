From: "GeekDuanLian" <GeekDuanLian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: NLS translations missing on Darwin after enabling strictDeps
Date: Sat, 05 Sep 2026 20:14:28 +0000
Message-ID: <560314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560314
X-GitHub-Login: GeekDuanLian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`git` built from current Nixpkgs on `aarch64-darwin` no longer includes NLS translation catalogs.

With `LANG=zh_CN.UTF-8`, Git always prints messages in English, and the resulting package does not contain:

```text
share/locale/zh_CN/LC_MESSAGES/git.mo
```

This is a regression compared with `nixpkgs-26.05-darwin`, where the Git package contains the locale directory and correctly prints Chinese messages with the same locale configuration.

The regression appears to be related to commit `a3c24cd214fea98863b733343c7ee8b21740fd96` (`git: enable strictDeps`).

The current Git package has `nlsSupport ? true` and includes `gettext` in `nativeBuildInputs`, but not in `buildInputs`. After `strictDeps = true` was enabled, the host-side configure checks on Darwin may no longer be able to see `libintl.h` / libintl from gettext.

This would cause Git's configure script to disable gettext support, resulting in no `.mo` catalogs being built or installed.


### Steps to reproduce

1. Build Git from the current unstable channel on `aarch64-darwin`:

```console
current="$(nix build --no-link --print-out-paths 'github:NixOS/nixpkgs/nixpkgs-unstable#git')"

find "$current/share" -path '*/zh_CN/LC_MESSAGES/git.mo'
```

There is no output.

2. Check that the package does not contain the locale directory:

```console
ls "$current/share/locale"
```

The directory does not exist.

3. Test Git with a Chinese locale:

```console
tmp="$(mktemp -d)"
"$current/bin/git" -C "$tmp" init

LANG=zh_CN.UTF-8 "$current/bin/git" -C "$tmp" status
```

Git prints its status messages in English.

4. Compare with the 26.05 Darwin channel:

```console
stable="$(nix build --no-link --print-out-paths 'github:NixOS/nixpkgs/nixpkgs-26.05-darwin#git')"

find "$stable/share" -path '*/zh_CN/LC_MESSAGES/git.mo'
```

This returns:

```text
.../share/locale/zh_CN/LC_MESSAGES/git.mo
```

and:

```console
LANG=zh_CN.UTF-8 "$stable/bin/git" -C "$tmp" status
```

prints Git's translated Chinese messages.

The same problem also affects `gitMinimal`, since it inherits `nlsSupport = true`.


### Expected behaviour

When `nlsSupport = true`, Git should build and install its gettext translation catalogs on Darwin.

For example:

```text
$out/share/locale/zh_CN/LC_MESSAGES/git.mo
```

should exist, and:

```console
LANG=zh_CN.UTF-8 git status
```

should use the Chinese translation, as it does with the Git package from `nixpkgs-26.05-darwin`.


### Screenshots

_No response_

### Relevant log output

```console
$ find "$current/share" -path '*/zh_CN/LC_MESSAGES/git.mo'
# no output

$ ls "$current/share/locale"
ls: .../share/locale: No such file or directory
```

### Additional context

The current Git expression still has:

```nix
nlsSupport ? true;

nativeBuildInputs = [
  deterministic-host-uname
  gettext
  perlPackages.perl
  makeWrapper
  pkg-config
];

buildInputs = [
  curl
  openssl
  zlib-ng
  expat
  libiconv
  bash
  # ...
];

strictDeps = true;
```

`makeFlags` also does not explicitly contain `NO_GETTEXT` when `nlsSupport` is left at its default:

```text
[
  "prefix=${out}",
  "ZLIB_NG=1",
  "SHELL_PATH=...",
  "PERL_PATH=...",
  "PYTHON_PATH=...",
  "NO_APPLE_COMMON_CRYPTO=1",
  "USE_LIBPCRE2=1",
  "TKFRAMEWORK=/nonexistent"
]
```

Commit `a3c24cd214fea98863b733343c7ee8b21740fd96` added `strictDeps = true` to the Git derivation.

The `nixpkgs-26.05-darwin` version has the same general placement of `gettext` in `nativeBuildInputs`, but does not enable `strictDeps`, and NLS works correctly there.

My suspicion is therefore that enabling `strictDeps` exposed an existing dependency classification issue: `gettext` is needed not only as a native build tool (`msgfmt`) but, on Darwin, also provides `libintl.h` / libintl needed by Git's configure and link steps.

I have confirmed the regression between current unstable and `nixpkgs-26.05-darwin`. I have not rebuilt the parent commit `4d37b90` locally because the required Darwin artifacts are no longer available from the binary cache.

AI disclosure: This issue report was drafted with assistance from ChatGPT (GPT-5.6 Sol). I manually reviewed the report and verified the described behaviour and reproduction results.


### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.22.3) 2.35.2`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@wmertens @kashw2 @me-and @philiptaron @zivarah @NixOS/darwin-core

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560314
