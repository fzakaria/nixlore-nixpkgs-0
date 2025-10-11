From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ete: init at 0-unstable-2025-08-17
Date: Sat, 11 Oct 2025 19:41:47 +0000
Message-ID: <448949.c3393617507@nixpkgs.nixlore.dev>
In-Reply-To: <448949@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949#issuecomment-3393617507
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is 32-bit build working for you @drupol?

I have your branch `drupol:push-tqnqlkklpwnr` as an input to my flake and the below in my `systemPackages`:

```
pkgs-drupol-ete.pkgsi686Linux.ete
```

I attempted to build it by running  `nix flake update nixpkgs-drupol-ete` (name of the flake input) and then `nixos-rebuild switch`.

The result was:

```
error: builder for '/nix/store/0qjfjm61l3n136zsjabdqm80v3skz8gc-ete-unwrapped-0-unstable-2025-08-17.drv' failed with exit code 1;
       last 25 log lines:
       > [ 74%] Built target cgame
       > [100%] Built target ete
       > Install the project...
       > -- Install configuration: "Release"
       > -- Installing: /nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/ete-ded.x86
       > -- Installing: /nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/ete.x86
       > -- Installing: /nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/etmain/cgame.mp.i386.so
       > -- Installing: /nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/etmain/qagame.mp.i386.so
       > -- Installing: /nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/etmain/ui.mp.i386.so
       > total 6160
       > drwxr-xr-x 1 nixbld nixbld     318 Oct 11 19:32 .
       > drwxr-xr-x 1 nixbld nixbld     238 Oct 11 19:31 ..
       > -rw-r--r-- 1 nixbld nixbld   21752 Oct 11 19:31 CMakeCache.txt
       > drwxr-xr-x 1 nixbld nixbld     514 Oct 11 19:32 CMakeFiles
       > -rw-r--r-- 1 nixbld nixbld  204577 Oct 11 19:31 Makefile
       > -rwxr-xr-x 1 nixbld nixbld 1242632 Oct 11 19:31 cgame.mp.i386.so
       > -rw-r--r-- 1 nixbld nixbld   11419 Oct 11 19:31 cmake_install.cmake
       > -rwxr-xr-x 1 nixbld nixbld  680464 Oct 11 19:31 ete-ded.x86
       > -rwxr-xr-x 1 nixbld nixbld 1751824 Oct 11 19:32 ete.x86
       > -rw-r--r-- 1 nixbld nixbld  828034 Oct 11 19:31 ete_opengl.a
       > -rw-r--r-- 1 nixbld nixbld     529 Oct 11 19:32 install_manifest.txt
       > -rw-r--r-- 1 nixbld nixbld  154176 Oct 11 19:31 libsplines.a
       > -rwxr-xr-x 1 nixbld nixbld  970960 Oct 11 19:31 qagame.mp.i386.so
       > -rwxr-xr-x 1 nixbld nixbld  416828 Oct 11 19:31 ui.mp.i386.so
       > mv: cannot stat '/nix/store/jq8qxf9h6xmvxv5bc05dmd2id58y0dga-ete-unwrapped-0-unstable-2025-08-17/lib/ete/ete-ded.i386': No such file or directory
       For full logs, run:
```
