From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octavePackages.audio: doesn't work when used in `octave.withPackages`
Date: Mon, 02 Mar 2026 22:14:43 +0000
Message-ID: <495990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495990
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Fails to build with `octave.withPackages`.

### Steps to reproduce

```shell
nix shell --impure --expr  'with import ./. {}; octave.withPackages (p: with p;[ audio ])' --command octave --eval "pkg list"
```

### Expected behaviour

Octave should list the packages it was build with.

### Relevant log output

```console
This is the error log

created 6 symlinks in user environment
warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 4 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 6 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 7 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 9 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 11 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 13 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 15 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 17 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

warning: autoload: '__midi__.oct' is not an absolute filename
warning: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 19 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9

error: '__audio_pkg_lock__' undefined near line 20, column 1
error: called from
    /nix/store/493qxs743dw94qr5n0ic88iq1xklcl9h-octave-10.3.0-env/share/octave/octave_packages/audio-2.0.10/PKG_ADD at line 20 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 146 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 619 column 9
error: ignoring const execution_exception& while preparing to exit
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@KarlJoad 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495990
