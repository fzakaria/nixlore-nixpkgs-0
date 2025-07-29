From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: pkgs.vimPlugins.YouCompleteMe
Date: Tue, 29 Jul 2025 23:13:49 +0000
Message-ID: <429485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429485
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

25.05

### Introduction

#### TLDR

- current `pkgs.vimPlugins.YouCompleteMe` plugin in `NixOS/nixpkgs` throws the following sorts of errors at run-time
   ```
   The ycmd server SHUT DOWN (restart with ':YcmRestartServer'). YCM core library not detected; you need to compile YCM before using it. Follow the instructions in the documentation.
   # ...
   ModuleNotFoundError: No module named 'ycm_core'
   ```
- modified testing version, after much struggling, returns similar errors
- ~~current hypothesis, there's some YouCompleteMe and/or ycmd install/download process that's silently failing...  err, or silently enough that Nix ain't catching it~~
- current tests, and experimentation, shows something in CMake/Nix build processes is encoding the Python version and other things into `ycm_core.so` file name, ex. it is outputing `ycm_core.cpython-<PYTHON_VERSION>-<SYSTEM>-gnu.so` and that messes with the `ImportCore` function within `third_party/ycmd/ycmd/utils.py`...  creating a sym-link during Nix `installPhase` seems to resolve run-time exceptions :tada:

______

## Template stuff

Building **`pkgs.vimPlugins.YouCompleteMe`** multiple times does not yield
bit-by-bit identical results, complicating the detection of Continuous
Integration (CI) breaches. For more information on this issue, visit
[reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

______

## Initial discovery of something being un-good

Installing this plugin via documented methods results in `vim` popping errors like;
```
2025-07-29 13:57:43,060 - ERROR - The ycmd server SHUT DOWN (restart with ':YcmRestartServer'). Unexpected exit code 0. Type ':YcmToggleLogs ycmd_53111_stderr_xub2ctz2.log' to check the logs.
2025-07-29 13:57:50,823 - ERROR - <urlopen error [Errno 111] Connection refused>
```
...  no logs are written to either, so on the hunt I've gone and what follows are details of what has been discovered, so far ;-)

### Steps to reproduce

______

> Note; template "Build the package", "Compare the build artifacts", and "Examine the build log" stuff seems to be not applicable.
>
> Check `NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/generated.nix` source-code and following modifications for evidence as to why these beliefs are believed.  TLDR: YouCompleteMe is a plugin, requires testing in `vim` to acktually verify things work.

______

---

Currently I'm, for _reasons_ using Home Manager at a system/module level

### `/etc/nixos/flake.nix`
```nix
{
  description = "System wide flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, home-manager, nixpkgs, ... }@attrs:
  let
    hostname = "nixos";
    system = "x86_64-linux";
  in
  {
    nixosConfigurations."${hostname}" = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = attrs;
      modules = [
        ## ...
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit nixpkgs;    ## Give `home-manager` inputs access to it
          };
        }
        nixos-hardware.nixosModules.dell-inspiron-7559
      ];
    };
  };
}
```
### `/etc/nixos/home-manager/programs/vim.nix`
```nix
{
  nixpkgs,
  pkgs,
  ...
}:

let
  ## Yoinked and modified from: NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/generated.nix
  YouCompleteMe = pkgs.vimUtils.buildVimPlugin {
    pname = "YouCompleteMe";
    version = "2024-12-16";
    src = pkgs.fetchFromGitHub {
      owner = "ycm-core";
      repo = "YouCompleteMe";
      rev = "131b1827354871a4e984c1660b6af0fefca755c3";
      sha256 = "14ja5wzbya8zfl66d1w0kzhpicpn9idhasral5xh9vqfmg3ql5rv";
      fetchSubmodules = true;
    };
    meta.homepage = "https://github.com/ycm-core/YouCompleteMe/";
    meta.hydraPlatforms = [ ];
    buildInputs = [
      nixpkgs.legacyPackages.x86_64-linux.cmake
    ];
    nativeBuildInputs = [
      pkgs.python3      ## Acktually needs to be python v3.7 or greater!!!
    ];
    preInstall = ''
      python install.py --verbose;
    '';
  };
in
{
  programs.vim = {
    enable = true;
    plugins = [
      YouCompleteMe
    ];
  };
}
```
...  Above I added the `buildInputs` and `nativeBuildInputs`, because YouCompleteMe is dependent on certain things during build/install, and other things during run-time.  Already had this sort of fun-time on Arch, which I use BTW™

Tragically that didn't make things happy!  Here's the next error I face-planted on;
```
error: builder for '/nix/store/blvcmx3snmhdkybjgkp078n8f396d2cz-vimplugin-YouCompleteMe-2024-12-16.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found Python3: /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python (found suitable version "3.13.4", minimum required is "3.6") found components: Interpreter Development Development.Module Development.Embe
```
### `/etc/nixos/home-manager/programs/vim.nix` **(diff)**

Okay, that's fine, update to the latest and greatest flavor of the Python;
```diff
     nativeBuildInputs = [
-      pkgs.python3      ## Acktually needs to be python v3.7 or greater!!!
+      pkgs.python310
     ];
```
...  Nope, no joy because the `install.py` desires Git as a dependency;
```
error: builder for '/nix/store/zfm0rml1qafm6vpbyn8406nqsawf9fb1-vimplugin-YouCompleteMe-2024-12-16.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found Python3: /nix/store/hhrj4klk9cci54mvrpr8bf8jam4bz9hj-python3-3.10.18/bin/python (found suitable version "3.10.18", minimum required is "3.6") found components: Interpreter Development Development.Module Development.Em
       > CMake Error at /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/ExternalProject/shared_internal_commands.cmake:943 (message):
       >   error: could not find git for clone of absl-populate
```
### `/etc/nixos/home-manager/programs/vim.nix` **(diff)**

Sure, I think, just get it some `get` then maybe happy?
```diff
     nativeBuildInputs = [
       pkgs.python310
+      pkgs.git
     ];
```
...  Nope, I should've known better!  NixOS wants reproducible builds, and YouCompleteMe going and downloading, and installing, things on it's own violates such wants;
```
error: builder for '/nix/store/7bqj1hhq0y9zrhsc5arb8al1mf4w5a7c-vimplugin-YouCompleteMe-2024-12-16.drv' failed with exit code 1;
       last 25 log lines:
       > fatal: unable to access 'https://github.com/abseil/abseil-cpp/': Could not resolve host: github.com
       > Had to git clone more than once: 3 times.
       > CMake Error at /build/ycm_build_o2ffhqey/_deps/absl-subbuild/absl-populate-prefix/tmp/absl-populate-gitclone.cmake:50 (message):
       >   Failed to clone repository: 'https://github.com/abseil/abseil-cpp'
```
______

## Musings and thoughts

Near as I can tell there's a conflict in expectations!

YouCompleteMe wants to manage it's own stuff.

NixOS does not take kindly to such wants.

Re-implementing `install.py` to conform with how NixOS do, is _kinda_ a big ask.

### Diffoscope log
```console

```
### Notify maintainers

> `git blame pkgs/applications/editors/vim/plugins/generated.nix` says;
```
0ab2c9642991c pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2023-09-26 20:31:31 +0200   569)   YouCompleteMe = buildVimPlugin {
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   570)     pname = "YouCompleteMe";
1d1775804d4bc pkgs/applications/editors/vim/plugins/generated.nix (Austin Horstman               2024-12-19 20:32:57 -0600   571)     version = "2024-12-16";
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   572)     src = fetchFromGitHub {
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   573)       owner = "ycm-core";
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   574)       repo = "YouCompleteMe";
1d1775804d4bc pkgs/applications/editors/vim/plugins/generated.nix (Austin Horstman               2024-12-19 20:32:57 -0600   575)       rev = "131b1827354871a4e984c1660b6af0fefca755c3";
1d1775804d4bc pkgs/applications/editors/vim/plugins/generated.nix (Austin Horstman               2024-12-19 20:32:57 -0600   576)       sha256 = "14ja5wzbya8zfl66d1w0kzhpicpn9idhasral5xh9vqfmg3ql5rv";
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   577)       fetchSubmodules = true;
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   578)     };
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   579)     meta.homepage = "https://github.com/ycm-core/YouCompleteMe/";
e8e5cb4bd383d pkgs/applications/editors/vim/plugins/generated.nix (PerchunPak                    2025-01-28 09:46:36 +0100   580)     meta.hydraPlatforms = [ ];
d525753eacb49 pkgs/applications/editors/vim/plugins/generated.nix (Matthieu Coudron              2022-04-02 17:58:02 +0200   581)   };
```
### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

## Update 2025-07-29 10:35 UTC

Adding `pkgs.ycmd` to the `nativeBuildInputs` seems to make some errors go away, at least when launching Vim.  However, acktually using YouCompleteMe within files, like TypeScript files, exposes it ain't happy once one starts making function calls within Vim.

---

### Update 2025-07-30 12:53 UTC

So forcibly restarting the YouCompleteMe server via Vim ex mode...
```vim
:YcmRestartServer
```
...  Exposed the next error;
```
Traceback (most recent call last):
  File "/nix/store/acbwaxc8fnxvamj7wizldh0brniqgg9r-vimplugin-YouCompleteMe-2024-12-16/python/ycm/youcompleteme.py", line 204, in _SetUpServer
    python_interpreter = paths.PathToPythonInterpreter()
  File "/nix/store/acbwaxc8fnxvamj7wizldh0brniqgg9r-vimplugin-YouCompleteMe-2024-12-16/python/ycm/paths.py", line 67, in PathToPythonInterpreter
    raise RuntimeError( "Cannot find Python 3.6+. "
                        "Set the 'g:ycm_server_python_interpreter' option "
                        "to a Python interpreter path." )
```
That seems easy enough to satisfy via;

> `programs.vim.extraConfig` **(snip)**
```
let g:ycm_server_python_interpreter = "${pkgs.python310Full.outPath}/bin/python"
```
...  However, now the server is exposed to not be in a chatty mood;
```
The ycmd server SHUT DOWN (restart with ':YcmRestartServer'). YCM core library not detected; you need to compile YCM before using it. Follow the instructions in the documentation.
```
And investigating further shows the `ycmd` server really ain't in a chatty mood;
```bash
nix-shell -p ycmd

ycmd --help
```
```
Traceback (most recent call last):
  File "/nix/store/wxm2vd8p50m3332z5rhac2gasvr3qgfw-ycmd-unstable-2023-11-06/bin/ycmd", line 63, in <module>
    from ycmd.hmac_plugin import HmacPlugin
  File "/nix/store/wxm2vd8p50m3332z5rhac2gasvr3qgfw-ycmd-unstable-2023-11-06/lib/ycmd/ycmd/hmac_plugin.py", line 19, in <module>
    from bottle import request, abort, response
  File "/nix/store/wxm2vd8p50m3332z5rhac2gasvr3qgfw-ycmd-unstable-2023-11-06/lib/ycmd/third_party/bottle/bottle.py", line 38, in <module>
    import base64, cgi, email.utils, functools, hmac, itertools, mimetypes,\
            os, re, subprocess, sys, tempfile, threading, time, warnings, hashlib
ModuleNotFoundError: No module named 'cgi'
```
Searching about for that `ModuleNotFoundError: No module named 'cgi'` error showed `cgi` is now `legacy-cgi` according to;

- https://stackoverflow.com/questions/79022412/chaquopy-modulenotfounderror-no-module-named-cgi
- https://peps.python.org/pep-0594/

...  but adding it to the `buildInputs` doesn't result in happiness;

> `~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix` **(diff)**
```diff
    buildInputs =
      with python3.pkgs;
      with llvmPackages;
      [
        abseil-cpp
        boost
        libllvm.all
        libclang.all
+       legacy-cgi
      ]
      ++ [
        jedi
        jedi-language-server
        pybind11
      ];
```
> `/etc/nixos/home-manager/programs/vim.nix` **(diff)**
```diff
 let
+  git-nixpkgs = import /home/s0ands0/git/hub/NixOS/nixpkgs {};
+
   ## Yoinked and modified from: NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/generated.nix
   YouCompleteMe = pkgs.vimUtils.buildVimPlugin {
@...@
     nativeBuildInputs = [
       pkgs.python3      ## Acktually needs to be python v3.7 or greater!!!
+      git-nixpkgs.pkgs.ycmd
     ];
```
Some hope still remains!  Because I did get some signs of life out of the `ycmd` server after updating it's references;

> `~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix` **(diff)**
```diff
      repo = "ycmd";
-     rev = "0607eed2bc211f88f82657b7781f4fe66579855b";
-     hash = "sha256-SzEcMQ4lX7NL2/g9tuhA6CaZ8pX/DGs7Fla/gr+RcOU=";
+     rev = "9160b4eee67ea61c8501bad36d061bcec5340021";
+     sha256 = "MSzYX1vXuhd4TNxUfHWaRu7O0r89az1XjZBIZ6B3gBk=";
      fetchSubmodules = true;
```
```bash
/nix/store/8rwk29jy3lwvwjs6dd9f674a0a3g0734-ycmd-unstable-2023-11-06/bin/ycmd --help
#> usage: ycmd [-h] [--host HOST] [--port PORT] [--log LOG] [--idle_suicide_seconds IDLE_SUICIDE_SECONDS] [--...
```
... Woot!  Now just gotta maybe have Vim clued into where that be?  Because now things be back to popping the following error when launching Vim;
```
The ycmd server SHUT DOWN (restart with ':YcmRestartServer'). YCM core library not detected; you need to compile YCM before using it. Follow the instructions in the documentation.
```
Hmm, seems there's still a missing dependency, or linkage, or something that makes `ycmd` unhappy when restarted via Vim...  Digging into the standard error logs shows;
```
2025-07-30 13:32:48,139 - ERROR - ycm_core library not detected; you need to compile it by running the build.py script. See the documentation for more details.
Traceback (most recent call last):
  File "/nix/store/sa7n3ks4nhd196qvfj9m9h7g9k35hf6p-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 502, in ImportAndCheckCore
    ycm_core = ImportCore()
  File "/nix/store/sa7n3ks4nhd196qvfj9m9h7g9k35hf6p-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 493, in ImportCore
    import ycm_core as ycm_core
ModuleNotFoundError: No module named 'ycm_core'
```
---

### Update 2025-07-31 09:12 UTC

Got signs of life from the `ycmd` by manually executing modified/updated version!
```bash
_ycmd_dir="/nix/store/8rwk29jy3lwvwjs6dd9f674a0a3g0734-ycmd-unstable-2023-11-06/"

"${_ycmd_dir}/bin/ycmd" --host localhost --port 41968 --options_file ${_ycmd_dir}/lib/ycmd/ycmd/default_settings.json
```
Vim still ain't happy to do `:YcmRestartServer` though, and logs still assert `ModuleNotFoundError: No module named 'ycm_core'`

And doing a bit of `find`-ing shows it is there as source code;
```bash
_plug_dir="/nix/store/qddb4ma948h6vz65mq2rv24cv0hyv83p-vimplugin-YouCompleteMe-2024-12-16"

find "${_plug_dir}" -type f -iname '*ycm_core*' -print
#> /nix/store/qddb4ma948h6vz65mq2rv24cv0hyv83p-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/cpp/ycm/ycm_core.cpp
```
... so it looks as though the `ycmd` is acktually bundled with the `pkgs.vimPlugins.YouCompleteMe` derivation?!

Meaning, if so, I'm now looping back to thinkin' this plugin really is non-reproducible due to how its `install.py` stuff wants to reach-out to GitHub and stuff :-|

---

### Update 2025-08-03 02:35 UTC

Made a bit of progress!  Still getting build errors, but their new build errors so I'll call it progress x-)

Here's the current, slimmed-down, state of my `home-manager` config for `vim` and YouCompleteMe plugin;
```nix
{
  pkgs,
  lib,
  vim-utilities,
  nixpkgs,
  ...
}:

let
  ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/generated.nix
  YouCompleteMe = pkgs.vimUtils.buildVimPlugin {
    pname = "YouCompleteMe";
    version = "2024-12-16";
    src = pkgs.fetchFromGitHub {
      owner = "ycm-core";
      repo = "YouCompleteMe";
      rev = "131b1827354871a4e984c1660b6af0fefca755c3";
      sha256 = "OxeKx6sO7wR7oSprBVtM9rJ44Z+Ah2YMdR8pvz4vSpI=";
      fetchSubmodules = true;
    };
    meta.homepage = "https://github.com/ycm-core/YouCompleteMe/";
    meta.hydraPlatforms = [ ];

    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
    dontConfigure = true;
    nativeBuildInputs = with pkgs; [
      cmake
      ninja
    ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;

    buildInputs = with pkgs; [
      ## Added due to breaking changes in recent Python minor version updates
      python3.pkgs.legacy-cgi

      ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
      abseil-cpp
      boost

      llvmPackages.libllvm.all
      llvmPackages.libclang.all

      python3.pkgs.jedi
      python3.pkgs.jedi-language-server
      python3.pkgs.pybind11
    ];

    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix -- buildPhase
    preInstall = ''
      export EXTERNAL_LIBCLANG_PATH="${pkgs.llvmPackages.libclang.lib.outPath}/lib/libclang.so";
      export EXTRA_CMAKE_ARGS="-DPATH_TO_LLVM_ROOT=${pkgs.llvmPackages.libllvm} -DUSE_SYSTEM_ABSEIL=true -Dabsl_ROOT=${pkgs.abseil-cpp.outPath}";
      ${pkgs.python3.pythonOnBuildForHost.interpreter} install.py --verbose --system-libclang --clang-completer --ninja;
    '';
  };
in
{
  programs.vim = {
    enable = true;

    plugins = [
      YouCompleteMe
    ];
  };
}
```
...  And the build error that be popping;

> `nix log /nix/store/<ID>-vimplugin-YouCompleteMe-2024-12-16.drv` **(snip)**
```
-- Found Threads: TRUE
-- Using libclang to provide semantic completion for C/C++/ObjC
-- Using external libclang: /build/source/third_party/ycmd/cpp/ycm/TEMP-NOTFOUND
-- Using STL hash tables
CMake Error at ycm/CMakeLists.txt:338 (message):
  Using Clang completer, but no libclang found.  Try setting
  EXTERNAL_LIBCLANG_PATH or revise your configuration
```
The latest revision is mostly stolen from the `NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix` file.

And `ycmd` as a standalone package does build; after updating `rev`, `sha256` and adding `legacy-cgi` to the `buildInputs`...  So I'm kinda confused why YouCompleteMe ain't happy when building `ycmd` with a similarly setup environment.

---

### Update 2025-08-03 10:18 UTC

- `ycm-core/ycmd` -- `d8c3b699dd95ba054ea5331972f9ddb40f0cb7d1` is broken on Nix when bundled with YouCompleteMe Vim plugin
- `ycm-core/ycmd` -- `9160b4eee67ea61c8501bad36d061bcec5340021` is functional on Nix as standalone package

Both are broken on Nix when using YouCompleteMe `install.py` and seems to be due to `find_library` is failing to find `libclang.so.1`

...  but **only** when `pkgs.vimUtils.buildVimPlugin` is involved?

I.E. things work fine via `stdenv.mkDerivation` defined in `NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix`, once updated like in in PR #430772 that is.

I feel reasonably confident in pointing at `buildVimPlugin`, or something involved in it's call stack, as likely source of `libclang` related issues.  Because even when removing what YouCompleteMe has as a Git Submodule, and replacing with what the previously mentioned PR packages eg.
```nix
preInstall = ''
  # ...
  mv -v $PWD/third_party/ycmd{,.bak};
  ln -vsd ${pkgs.ycmd.src.outPath} "$PWD/third_party/ycmd";
  # ...
'';
```
...  builds via YouCompleteMe plugin still fail with a;
```
-- Found Threads: TRUE
-- Using libclang to provide semantic completion for C/C++/ObjC
-- Using external libclang: /build/source/third_party/ycmd/cpp/ycm/TEMP-NOTFOUND
-- Using STL hash tables
CMake Error at ycm/CMakeLists.txt:338 (message):
  Using Clang completer, but no libclang found.  Try setting
  EXTERNAL_LIBCLANG_PATH or revise your configuration
```
I've tried skipping past YouCompleteMe's `install.py`, by `pushd`-ing into the sub-directory for `ycmd` and calling `build.py` and same sad story there too.

---

### Update 2025-08-05 09:19 UTC

Further investigation (FAFO-ing) shows `pkgs` within `home-manager` may not be the same as `pkgs` within a system level NixOS scope?!

And trying to inherit system level `nixpkgs` via Flake input/output doesn't result in joy either, ex.

> `/etc/nixos/flake.nix`
```nix
{
  description = "System wide flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs = { self, home-manager, nixpkgs, ... }@attrs:
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = attrs;
      modules = [
        ## ...
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit nixpkgs;    ## Give `home-manager` inputs access to it
          };
        }
        nixos-hardware.nixosModules.dell-inspiron-7559
      ];
    };
  };
}
```
> `/etc/nixos/home-manager/you-complete-me-deps-test.nix`
```nix
{ pkgs, lib, nixpkgs, ... }:

{
  ## These throw errors
  home.packages = with pkgs; [
    llvmPackages.libllvm.all
    llvmPackages.libclang.all
  ];

  ## These throw errors
  home.packages = with nixpkgs; [
    llvmPackages.libllvm.all
    llvmPackages.libclang.all
  ];
}
```
...  so installing YouCompleteMe's `ycmd` dependencies to a user's home and then installing in non-reproducible way seems to be a non-starter.

Also I tried installing the `pkgs.vimPlugins.vim-plug` plugin, not that it'll likely help until I resolve my skill issues with `llvmPackages` but that too seems to have other issues :-|

Issues like `vim-plug` when installed via `programs.vim.plugins` doesn't seem to get loaded by Vim, because;
```
Error detected while processing /nix/store/qr61hmza27j8w82b8fh1bpymxiq1s6wn-vimrc:
line  330:
E117: Unknown function: plug#begin
line  332:
E492: Not an editor command: Plug 'ycm-core/YouCompleteMe', { 'do': 'CXX=$(which g++) ./install.py --clang-completer --cs-completer --go-completer --java-completer --rust-completer --ts-completer' }
line  334:
E117: Unknown function: plug#end
Press ENTER or type command to continue
```
---

### Update 2025-08-05 13:46 UTC

Woot!  Maybe good news, have got past build errors by ignoring certain things that `buildVimPlugin` execution flow does, and making other questionable choices x-)

I will still need to test if it'll acktually get loaded, and work, with Vim but no build errors I'm gonna call progress for now.

For the adventiourious here be the current, and very messy, Nix (non-home-manager) module file
```nix
{
  pkgs,
  lib,
  buildVimPlugin,
  buildNeovimPlugin,
  fetchFromGitHub,
  stdenv,
}:

  # buildVimPlugin {
  stdenv.mkDerivation rec {
    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
    unpackPhase = "";
    configurePhase = ":";
    buildPhase = ":";
    # preInstall = "";
    postInstall = "";
    path = ".";
    addonInfo = null;

    pname = "YouCompleteMe";
    version = "2024-12-16";
    src = fetchFromGitHub {
      owner = "ycm-core";
      repo = "YouCompleteMe";
      rev = "131b1827354871a4e984c1660b6af0fefca755c3";
      sha256 = "OxeKx6sO7wR7oSprBVtM9rJ44Z+Ah2YMdR8pvz4vSpI=";
      fetchSubmodules = true;
    };
    meta.homepage = "https://github.com/ycm-core/YouCompleteMe/";
    meta.hydraPlatforms = [ ];

    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
    nativeBuildInputs = with pkgs; [
      cmake
      ninja
    ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
    buildInputs = with pkgs; [
      ## Added due to breaking changes in recent Python minor version updates
      python3.pkgs.legacy-cgi

      ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
      abseil-cpp
      boost

      llvmPackages.libllvm.all
      llvmPackages.libclang.all

      python3.pkgs.jedi
      python3.pkgs.jedi-language-server
      python3.pkgs.pybind11
    ];
    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix -- buildPhase
    preInstall = ''
      export EXTERNAL_LIBCLANG_PATH="${pkgs.llvmPackages.libclang.lib.outPath}/lib/libclang.so.19.1";
      export EXTRA_CMAKE_ARGS="-DPATH_TO_LLVM_ROOT=${pkgs.llvmPackages.libllvm} -DUSE_SYSTEM_ABSEIL=true -Dabsl_ROOT=${pkgs.abseil-cpp} -DEXTERNAL_LIBCLANG_PATH=${pkgs.llvmPackages.libclang.lib.outPath}/lib/libclang.so.19.1";
      ${pkgs.python3.pythonOnBuildForHost.interpreter} install.py --verbose --system-libclang --clang-completer --ninja;
    '';

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
    rtpPath = ".";

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix -- installPhase
    installPhase = ''
      runHook preInstall

      target=$out/${rtpPath}/${path}
      mkdir -p $out/${rtpPath}
      cp -r . $target

      runHook postInstall
    '';
    meta = {
      platforms = lib.platforms.all;
    };


    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
    name = "vimplugin-YouCompleteMe-2024-12-16";
    # dont move the "doc" folder since vim expects it
    forceShare = [
      "man"
      "info"
    ];

    doCheck = true;
  }
```
...  and a `nix-build <file>.nix` doesn't throw any errors (-!

---

### Update 2025-08-06 09:37 UTC

No joy, and back to the `ModuleNotFoundError: No module named 'ycm_core'` errors that were popping after updating `ycmd` system scoped package :-[

Which leads me to believe PR #430772 may need additional testing, more than just running the `--help` option at least.

On a positive note; I found the `YouCompleteMe` plugin is overridden by `pkgs/applications/editors/vim/plugins/overrides.nix` which lists some maintainers...
So a warm howdy to, @MarcWeber, @jagajaga, and @melnary!...  I've got some issues, technical and/or skill issues, and would much appreciate a (wellness) check on if this plugin and Nix can coexist x-)

---

## Update 2025-08-09 07:01 UTC
```
Traceback (most recent call last):
  File "/nix/store/byxi5vw8n91ahqsv35cablwmrqllnh68-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 505, in ImportAndCheckCore
    ycm_core = ImportCore()
  File "/nix/store/byxi5vw8n91ahqsv35cablwmrqllnh68-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 493, in ImportCore
    import ycm_core as ycm_core
ModuleNotFoundError: No module named 'ycm_core'
```
> `third_party/ycmd/ycmd/utils.py` -- line `58`
```python
CORE_MISSING_ERROR_REGEX = re.compile( "No module named '?ycm_core'?" )
```
> `third_party/ycmd/ycmd/utils.py` -- lines `490` through `524`
```python
def ImportCore():
  """Imports and returns the ycm_core module. This function exists for easily
  mocking this import in tests."""
  import ycm_core as ycm_core
  return ycm_core


def ImportAndCheckCore():
  """Checks if ycm_core library is compatible and returns with an exit
  status."""
  try:
    try:
      ycm_core = ImportCore()
    except ImportError:
      LoadYcmCoreDependencies()
      ycm_core = ImportCore()
  except ImportError as error:
    message = str( error )
    if CORE_MISSING_ERROR_REGEX.match( message ):
      LOGGER.exception( CORE_MISSING_MESSAGE )
      return CORE_MISSING_STATUS
    LOGGER.exception( message )
    return CORE_UNEXPECTED_STATUS

  try:
    current_core_version = ycm_core.YcmCoreVersion()
  except AttributeError:
    LOGGER.exception( CORE_OUTDATED_MESSAGE )
    return CORE_OUTDATED_STATUS

  if ExpectedCoreVersion() != current_core_version:
    LOGGER.error( CORE_OUTDATED_MESSAGE )
    return CORE_OUTDATED_STATUS

  return CORE_COMPATIBLE_STATUS
```
```bash
find result/ -name '*ycm_core*' -print;
#> result/third_party/ycmd/ycm_core.cpython-313-x86_64-linux-gnu.so
#> result/third_party/ycmd/cpp/ycm/ycm_core.cpp
```
```bash
grep --recursive -En '.*ycm_core.*' result/**/*.py | grep -v test
grep --recursive -En '.*ImportCore.*' result/**/*.py | grep -v test
# ...
#> result/third_party/ycmd/ycmd/utils.py:490:def ImportCore():
```
Near as what I can find it looks like `ImportCore` from `utils.py` is trying to import an `.so` file built from `third_party/ycmd/cpp/ycm/ycm_core.cpp`, but ain't finding it due to either YouCompleteMe's build phase or Nix's naming the output `third_party/ycmd/ycm_core.cpython-313-x86_64-linux-gnu.so`

And adding a symbolic link to the `installPhase` shows a new error;
```
Traceback (most recent call last):
  File "/nix/store/2xiirx3wpf0dr1fkll8i0yxc0v7pazaz-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 505, in ImportAndCheckCore
    ycm_core = ImportCore()
  File "/nix/store/2xiirx3wpf0dr1fkll8i0yxc0v7pazaz-vimplugin-YouCompleteMe-2024-12-16/third_party/ycmd/ycmd/utils.py", line 493, in ImportCore
    import ycm_core as ycm_core
ImportError: Python version mismatch: module was compiled for Python 3.13, but the interpreter version is incompatible: 3.10.18 (main, Jun  3 2025, 18:23:41) [GCC 14.3.0].
```
...  And new errors is what I call progress!

Checking the `${pkgs.python3.pythonOnBuildForHost.interpreter}` (defined in the `preInstall` phase for now) value via REPL shows it indeed resolves to `/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13`, that all _should_ be a reasonably easy fix...  And it was!!!

It is gross to look at but the following seems to not throw any errors during build **`||`** (and more importantly) does not seem to throw any errors during run time either :tada:
```nix
{
  pkgs ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).pkgs,
  lib ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).lib,
  fetchFromGitHub ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).pkgs.fetchFromGitHub,
  stdenv ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).stdenv,
  vimUtils ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).pkgs.vimUtils,
  callPackage ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).callPackage,
  makeSetupHook ? (import /home/s0ands0/git/hub/NixOS/nixpkgs {}).makeSetupHook,
}:

let
  ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
  rtpPath = ".";
  vimGenDocHook = callPackage (
    { vim }:
    makeSetupHook {
      name = "vim-gen-doc-hook";
      propagatedBuildInputs = [ vim ];
      substitutions = {
        vimBinary = "${vim}/bin/vim";
        inherit rtpPath;
      };
    } ../../hooks/vim-gen-doc-hook.sh
  ) { };
in

  # vimUtils.buildVimPlugin rec {
  stdenv.mkDerivation rec {
    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
    unpackPhase = "";
    configurePhase = ":";
    # buildPhase = ":";
    # preInstall = "";
    postInstall = "";
    path = ".";
    addonInfo = null;

    pname = "YouCompleteMe";
    version = "2024-12-16";

    src = fetchFromGitHub {
      owner = "ycm-core";
      repo = "YouCompleteMe";
      rev = "131b1827354871a4e984c1660b6af0fefca755c3";
      sha256 = "OxeKx6sO7wR7oSprBVtM9rJ44Z+Ah2YMdR8pvz4vSpI=";
      fetchSubmodules = true;
    };

    meta = {
      platforms = lib.platforms.unix;
      description = "Code-completion engine for Vim";
      # mainProgram = "";
      homepage = "https://github.com/${src.owner}/${src.repo}";
      license = lib.licenses.gpl3Only;
      hydraPlatforms = [ ];
      maintainers = with lib.maintainers; [
        S0AndS0
      ];
    };


    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
    nativeBuildInputs = with pkgs; [
      cmake
      ninja
    ]
    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
      vimGenDocHook
    ];

    buildInputs = with pkgs; [
      ## Added due to breaking changes in recent Python minor version updates
      python3.pkgs.legacy-cgi

      ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix
      abseil-cpp
      boost

      llvmPackages.libllvm.all
      llvmPackages.libclang.all

      python3.pkgs.jedi
      python3.pkgs.jedi-language-server
      python3.pkgs.pybind11
      python310Full
    ];
    ## ~/git/hub/NixOS/nixpkgs/pkgs/by-name/yc/ycmd/package.nix -- buildPhase
    preInstall = ''
      export EXTERNAL_LIBCLANG_PATH="${pkgs.llvmPackages.libclang.lib.outPath}/lib/libclang.so.19.1";
      export EXTRA_CMAKE_ARGS="-DPATH_TO_LLVM_ROOT=${pkgs.llvmPackages.libllvm} -DUSE_SYSTEM_ABSEIL=true -Dabsl_ROOT=${pkgs.abseil-cpp} -DEXTERNAL_LIBCLANG_PATH=${pkgs.llvmPackages.libclang.lib.outPath}/lib/libclang.so.19.1";
      ${pkgs.python310Full.pythonOnBuildForHost.interpreter} install.py --verbose --system-libclang --clang-completer --ninja;
    '';

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
    # rtpPath = ".";

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/overrides.nix -- YouCompleteMe
    buildPhase = ''
      substituteInPlace plugin/youcompleteme.vim \
        --replace-fail "'ycm_path_to_python_interpreter', '''" \
        "'ycm_path_to_python_interpreter', '${pkgs.python3}/bin/python3'"
    '';

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix -- installPhase
    installPhase = ''
      runHook preInstall;

      target=$out/${rtpPath}/${path};
      mkdir -p $out/${rtpPath};
      cp -r . $target;

      _special_ycm_core_so="$(find $target/third_party/ycmd -maxdepth 1 -type f -name 'ycm_core.cypython-[[:digit:]]*.so' -print | head -n1)";
      if ! [[ -f "$target/third_party/ycmd/ycm_core.so" ]] && [[ -f "$_special_ycm_core_so" ]]; then
        ln -s $_special_ycm_core_so $target/third_party/ycmd/ycm_core.so;
      fi

      runHook postInstall;
    '';

    ## ~/git/hub/NixOS/nixpkgs/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
    name = "vimplugin-YouCompleteMe-2024-12-16";
    # dont move the "doc" folder since vim expects it
    forceShare = [
      "man"
      "info"
    ];

    doCheck = true;

    passthru = {
      vimPlugin = true;
    };

  }
```
I'm gonna go touch grass, but when I next return there may be a new PR to review ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429485
