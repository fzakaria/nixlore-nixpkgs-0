From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Tue, 24 Mar 2026 07:23:26 +0000
Message-ID: <501660.c4115974545@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4115974545
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl That’s point of `meta.outputsToInstall`, no? …to provide the default install set (which is normally bin + man, but we also want doc + data). The advantage is that a user _could_ opt into just the bin if space-constrained (which is more ideal than the “lazy” way of just install everything that most of us do); this include things like `lib.getExe pkgs.nixtamal` which would then only get `bin` (smaller, more efficient).

If not, out + lib should have been the install instead of bin + lib (where bin shouldn’t have manpages & such).

I did finally have some WiFi to just test the whole setup. I applied this patch as is & removed my upstream overlay.

```kdl
version "1.0.0"
patches {
	nixtamal-1.1.5 "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/501660.patch"
}
inputs {
	nixpkgs {
		archive {
			url "https://github.com/NixOS/nixpkgs/archive/{{fresh_value}}.tar.gz"
		}
		hash algorithm=SHA-256
		fresh-cmd {
			$ git ls-remote --heads "https://github.com/NixOS/nixpkgs.git" --refs "refs/heads/nixos-unstable"
			| cut -f1
		}
		patches nixtamal-1.1.5
	}
}
```

The rebuild. Nix shell shows all.

```console
nix-repl> :b nixtamal

This derivation produced the following outputs:
  bin -> /nix/store/lamckn58r68mmi79hd7bb9b32nhrlkfr-ocaml5.4.1-nixtamal-1.1.5-bin
  data -> /nix/store/1rc5y2l54jv4g3lpv1nkp2zvgdiqwzbd-ocaml5.4.1-nixtamal-1.1.5-data
  doc -> /nix/store/x8gx7imsccdfkygwqz6x6m1acn1q1xfv-ocaml5.4.1-nixtamal-1.1.5-doc
  lib -> /nix/store/b4gbx18f5ln3w5srfqyg3sib3nra217x-ocaml5.4.1-nixtamal-1.1.5-lib
  man -> /nix/store/024km9ki9d8f4blgbbi87vpdif4qlvkk-ocaml5.4.1-nixtamal-1.1.5-man
  out -> /nix/store/88c32gbq6z3aav04ml62v88xn0yxgi6c-ocaml5.4.1-nixtamal-1.1.5
 ```
 
 probe current system:
 
 ```console
 $ find /run/current-system/sw/bin -name "nixtamal" -type f -o -name "nixtamal" -type l
/run/current-system/sw/bin/nixtamal
$ realpath (find /run/current-system/sw/bin -name "nixtamal" -type f -o -name "nixtamal" -type l)
/nix/store/lamckn58r68mmi79hd7bb9b32nhrlkfr-ocaml5.4.1-nixtamal-1.1.5-bin/bin/nixtamal
$ find /run/current-system/sw/share -maxdepth 2 -name "nixtamal" -type l
/run/current-system/sw/share/doc/nixtamal
/run/current-system/sw/share/nixtamal
$ realpath (find /run/current-system/sw/share -maxdepth 2 -name "nixtamal" -type l)
/nix/store/x8gx7imsccdfkygwqz6x6m1acn1q1xfv-ocaml5.4.1-nixtamal-1.1.5-doc/share/doc/nixtamal
/nix/store/1rc5y2l54jv4g3lpv1nkp2zvgdiqwzbd-ocaml5.4.1-nixtamal-1.1.5-data/share/nixtamal
$ ls /nix/store/x8gx7imsccdfkygwqz6x6m1acn1q1xfv-ocaml5.4.1-nixtamal-1.1.5-doc/share/doc/nixtamal/
CHANGELOG.rst  license  LICENSE.txt  README.rst
$ tree /nix/store/1rc5y2l54jv4g3lpv1nkp2zvgdiqwzbd-ocaml5.4.1-nixtamal-1.1.5-data/share/nixtamal/
└── schema
    └── manifest.kdl

2 directories, 1 file
manifest.kdl
$ find /run/current-system/sw/share/man -name "nixtamal*" -type l
/run/current-system/sw/share/man/man1/nixtamal.1.gz
/run/current-system/sw/share/man/man5/nixtamal-manifest.5.gz
$ realpath (find /run/current-system/sw/share/man -name "nixtamal*" -type l)
/nix/store/024km9ki9d8f4blgbbi87vpdif4qlvkk-ocaml5.4.1-nixtamal-1.1.5-man/share/man/man1/nixtamal.1.gz
/nix/store/024km9ki9d8f4blgbbi87vpdif4qlvkk-ocaml5.4.1-nixtamal-1.1.5-man/share/man/man5/nixtamal-manifest.5.gz
$ find /run/current-system/sw/lib -name "*nixtamal*" -type l
```

^ note everything found *except* lib (expected)
