From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 15:23:46 +0000
Message-ID: <592986.c7166775694@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986#issuecomment-7166775694
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we do something like `env.PYTHON_CONFIG = lib.getExe' python3Packages.python.pythonOnBuildForHost "python3-config";` instead of these bash hacks?

No, we can't. `pythonOnBuildForHost`'s `python3-config` returns `buildPlatform` paths. Using it breaks cross-compilation when `AC_LINK_IFELSE` compiles against build `pyconfig.h` and tries to link the host binary against build `libpython`.

Host `python3-config` is just a shell script with the right host paths, but cpython patches its shebang to host bash, so it can't be executed directly on the build machine.

```
➜ head -n3 /nix/store/8kvm4mhp11lzp547ld0myadbkllyzigx-python3-x86_64-unknown-linux-musl-3.14.10/bin/python3-config
#!/nix/store/43pbbmp59zrykv463136zlqn5fjgb080-bash-x86_64-unknown-linux-musl-5.3p20/bin/sh

# Keep this script in sync with python-config.in

➜ file $(realpath /nix/store/43pbbmp59zrykv463136zlqn5fjgb080-bash-x86_64-unknown-linux-musl-5.3p20/bin/sh)
/nix/store/43pbbmp59zrykv463136zlqn5fjgb080-bash-x86_64-unknown-linux-musl-5.3p20/bin/bash: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/ww2iy92zbj0fxvvsxbagnnlg6m4g7f8x-musl-x86_64-unknown-linux-musl-1.2.6/lib/ld-musl-x86_64.so.1, BuildID[sha1]=09e5e7663532e1c0d56a8c14e549ab8481851ee6, not stripped
```

Wrapping it with `buildPackages.bashNonInteractive` runs that script on build while keeping $0 pointing to the host python prefix.
