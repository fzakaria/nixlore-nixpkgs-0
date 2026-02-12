From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build scripts_gdb
Date: Thu, 12 Feb 2026 06:25:24 +0000
Message-ID: <432405.c3888916610@nixpkgs.nixlore.dev>
In-Reply-To: <432405@nixpkgs.nixlore.dev>
References: <432405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432405#issuecomment-3888916610
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hiya. Is `GDB_SCRIPTS = yes` the option that's supposed to trigger `make` to preprocess `scripts/gdb/linux/constants.py.in` into `constants.py`? Currently, `source $GDB_SCRIPT_DIR/vmlinux-gdb.py`[^1] (with `GDB_SCRIPTS = yes`) fails trying to `import linux.constants`

[^1]: https://wiki.nixos.org/wiki/Kernel_Debugging_with_QEMU#Loading_module_symbols_and_accurate_kernel_sources

EDIT: https://github.com/torvalds/linux/commit/2047ace96679a146c8573520a080f9dfa06a2c98 is as far as I could trace this so far... My understanding is that this must trigger `make constants.py` when `CONFIG_GDB_SCRIPTS` is set. However, https://github.com/torvalds/linux/commit/6b219431037bf98c9efd49716aea9b68440477a3 seems to suggest one must run `make gdb_scripts` manually?
EDIT2: `extraMakeFlags = ... + [ "scripts_gdb" ]` `->` "`'scripts_gdb` given more than once in the same rule"
EDIT3: there's `GEN scripts/gdb/linux/constants.py` in the logs... are we just copying from the wrong place?
