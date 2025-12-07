From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 18:51:19 +0000
Message-ID: <461391.rc2596516425@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591101873@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596516425
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -26,12 +28,45 @@ buildPythonPackage rec {
> [...]
> +    # Patch Ion-C version detection.
> +    # Parameters based on commit pointed from ion-python-0.13.0.
> +    #  10 commits from tag matching version in project file
> +    #  4 first hex digits of hash
> +    # https://github.com/amazon-ion/ion-c/compare/v1.1.2...6d4de4150fe162dde3fad55cefee8d3ec64fb974
> +    substituteInPlace ion-c/cmake/VersionHeader.cmake \
> +      --replace-warn 'set(IONC_FULL_VERSION "''${CMAKE_PROJECT_VERSION}")' \
> +                     'set(IONC_FULL_VERSION "v1.1.2-10-g6d4d")'

> > I don't know how to make sure it is updated automatically
> 
> by adding an update script

I did peek into [Nixpkgs manual for automatic updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) and into [wiki for update scripts](https://wiki.nixos.org/w/index.php?title=Nixpkgs/Update_Scripts). I also searched for similar scripts (`bat $(find . -name update.sh)` and `rg -PA10 'passthru\.updateScript = (?!\./update\.sh)'`) that fetch Git submodule hash, but found nothing. Most of them focused on updating versions and revisions of root repo. Some do produce . And I doubt [`nix-update`](https://github.com/Mic92/nix-update) supports injecting hash of submodule into patching script or arbitrary file.  

Beside that, I'm skeptical about usefulness of update script given that we have `46aebb0-Address-incompatible-pointer-errors.patch` that likely will cause conflict.  
Per preference in other comment we do want to see build failure with that conflict rather than apply patch conditionally.

I suspect that most of these changes will not survive version update anyway.

Is it really worth to into having special update script in this case?

> 
> > fail derivation when submodule pointed commit diverges from one specified here.
> 
> Compare the revisions in `postPatch`.

How do I get revision of submodule `postPatch`?

There is no `.git` folders in build sandbox.

Below output of next commands
```bash
ls -la .
cat .gitmodules
ls -la ion-c
```
```plain
total 80
drwxr-xr-x  8 nixbld nixbld  3488 Jan  2  1980 .
drwx------  3 nixbld nixbld  3488 Dec  7 18:05 ..
drwxr-xr-x  3 nixbld nixbld  3488 Jan  2  1980 .github
-rw-r--r--  1 nixbld nixbld   178 Jan  2  1980 .gitignore
-rw-r--r--  1 nixbld nixbld   198 Jan  2  1980 .gitmodules
-rw-r--r--  1 nixbld nixbld  5978 Jan  2  1980 CHANGES.md
-rw-r--r--  1 nixbld nixbld   311 Jan  2  1980 CODE_OF_CONDUCT.md
-rw-r--r--  1 nixbld nixbld  3579 Jan  2  1980 CONTRIBUTING.md
-rw-r--r--  1 nixbld nixbld  7521 Jan  2  1980 C_EXTENSION.md
-rw-r--r--  1 nixbld nixbld 11357 Jan  2  1980 LICENSE
-rw-r--r--  1 nixbld nixbld   208 Jan  2  1980 MANIFEST.in
-rw-r--r--  1 nixbld nixbld    96 Jan  2  1980 NOTICE
-rw-r--r--  1 nixbld nixbld  3988 Jan  2  1980 README.md
drwxr-xr-x  4 nixbld nixbld  3488 Jan  2  1980 amazon
drwxr-xr-x  2 nixbld nixbld  3488 Jan  2  1980 docs
-rw-r--r--  1 nixbld nixbld  6509 Dec  7 18:05 install.py
drwxr-xr-x 10 nixbld nixbld  3488 Jan  2  1980 ion-c
-rw-r--r--  1 nixbld nixbld    46 Jan  2  1980 pytest.ini
-rw-r--r--  1 nixbld nixbld   320 Jan  2  1980 requirements.txt
-rw-r--r--  1 nixbld nixbld    77 Jan  2  1980 requirements_benchmark.txt
-rw-r--r--  1 nixbld nixbld    22 Jan  2  1980 setup.cfg
-rw-r--r--  1 nixbld nixbld  2308 Dec  7 18:05 setup.py
drwxr-xr-x  3 nixbld nixbld  3488 Jan  2  1980 tests
-rw-r--r--  1 nixbld nixbld   146 Jan  2  1980 tox.ini
drwxr-xr-x  4 nixbld nixbld  3488 Jan  2  1980 vectors
[submodule "ion-tests"]
	path = vectors
	url = https://github.com/amazon-ion/ion-tests
	branch = master
[submodule "ion-c"]
	path = ion-c
	url = https://github.com/amazon-ion/ion-c
	branch = master
total 178
drwxr-xr-x 10 nixbld nixbld   3488 Jan  2  1980 .
drwxr-xr-x  8 nixbld nixbld   3488 Jan  2  1980 ..
-rw-r--r--  1 nixbld nixbld    367 Jan  2  1980 .appveyor.yml
drwxr-xr-x  3 nixbld nixbld   3488 Jan  2  1980 .github
-rw-r--r--  1 nixbld nixbld   4658 Jan  2  1980 .gitignore
-rw-r--r--  1 nixbld nixbld    841 Jan  2  1980 .gitmodules
-rw-r--r--  1 nixbld nixbld   4236 Jan  2  1980 CMakeLists.txt
-rw-r--r--  1 nixbld nixbld    311 Jan  2  1980 CODE_OF_CONDUCT.md
-rw-r--r--  1 nixbld nixbld   3559 Jan  2  1980 CONTRIBUTING.md
-rw-r--r--  1 nixbld nixbld 106342 Jan  2  1980 Doxyfile
-rw-r--r--  1 nixbld nixbld  10173 Jan  2  1980 LICENSE
-rw-r--r--  1 nixbld nixbld     91 Jan  2  1980 NOTICE
-rw-r--r--  1 nixbld nixbld   2158 Jan  2  1980 README.md
-rwxr-xr-x  1 nixbld nixbld    293 Jan  2  1980 build-debug.sh
-rwxr-xr-x  1 nixbld nixbld    301 Jan  2  1980 build-release.sh
-rw-r--r--  1 nixbld nixbld    381 Jan  2  1980 build_version.h.in
drwxr-xr-x  2 nixbld nixbld   3488 Jan  2  1980 cmake
-rwxr-xr-x  1 nixbld nixbld     56 Jan  2  1980 debug-tests.sh
drwxr-xr-x  3 nixbld nixbld   3488 Jan  2  1980 decNumber
drwxr-xr-x  3 nixbld nixbld   3488 Jan  2  1980 deps
drwxr-xr-x  4 nixbld nixbld   3488 Jan  2  1980 ion-tests
drwxr-xr-x  4 nixbld nixbld   3488 Dec  7 18:05 ionc
drwxr-xr-x  2 nixbld nixbld   3488 Jan  2  1980 test
drwxr-xr-x  7 nixbld nixbld   3488 Jan  2  1980 tools
```

In [manual for `fetchFromGitHub`](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) found `leaveDotGit` that I expect will allow to obtain hash of `ion-c`. But there seems to be an advise against using it in [section for `fetchgit`](https://nixos.org/manual/nixpkgs/stable/#fetchgit):

> Whether the `.git` directory of the clone should *not* be removed after checkout.
>
>    Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
>    Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.

Any suggestions?

P.S. I probably can duplicate source hash (includes submodule) from `src` in `postPatch` and compare that two copies are the same. But not sure if this is more useful than having comment stating that update of that hash requires revising `postPatch`.
