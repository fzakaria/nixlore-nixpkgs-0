From: "avosirenfal" <avosirenfal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: Public suffix list read at runtime to prevent mass rebuilds
Date: Sat, 17 Oct 2026 04:45:46 +0000
Message-ID: <575126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575126
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed I had two separate copies of the same `ghc` version in my `/nix/store`, one from direnv and one from my system closure. They only differ in the transitive dependency `publicsuffix-list`, which does not seem like a good reason to rebuild other packages. Furthermore, this transitive dependency is reached through `curl`, which is a common dependency.

I believe nixos should handle this similarly to how ca-certificates are handled. For any unaware, you can read more about the public suffix list [here](https://publicsuffix.org/). It is updated [often](https://github.com/publicsuffix/list/commits/main/).

- libpsl also says in the [commit](https://github.com/rockdaboot/libpsl/commit/ff29f13d8fd3a18ded5145ca61fb69e52ab9a9d7) that added the `--with-psl-distfile` configure option that it's intended for a distribution wide PSL that's updated regularly.
- This is the normal behavior on other Linux distributions, for the same reasons. ([Debian/Ubuntu](https://metadata-backend.security.debian.org/changelogs/updates/main/p/publicsuffix/built-using_README.Debian), [Fedora](https://src.fedoraproject.org/rpms/publicsuffix-list/blob/rawhide/f/publicsuffix-list.spec#_62), [CentOS/RHEL](https://gitlab.com/redhat/centos-stream/rpms/publicsuffix-list/-/blob/c10s/publicsuffix-list.spec#L62), [ArchLinux](https://gitlab.archlinux.org/archlinux/packaging/packages/publicsuffix-list/-/blob/main/PKGBUILD#L26), et al)
```console
$ dix /nix/store/2xi3cdc5hls8cxzml56dm4yzz7mcplk6-ghc-9.10.3 /nix/store/bidxnrja5lch12iscmz8qf24v1b07gzr-ghc-9.10.3
<<< /nix/store/2xi3cdc5hls8cxzml56dm4yzz7mcplk6-ghc-9.10.3
>>> /nix/store/bidxnrja5lch12iscmz8qf24v1b07gzr-ghc-9.10.3

CHANGED
[D.] publicsuffix-list 0-unstable-2026-07-25 -> 0-unstable-2026-06-24

SIZE: 2.96 GiB -> 2.96 GiB
DIFF: 112 KiB
```
```console
$ nix-store -qR /nix/store/bidxnrja5lch12iscmz8qf24v1b07gzr-ghc-9.10.3 | grep publicsuffix
/nix/store/n1axb0xwihqfzijxmcna23rnw8h9c8s3-publicsuffix-list-0-unstable-2026-06-24
```
```console
$ nix-store -qR /nix/store/2xi3cdc5hls8cxzml56dm4yzz7mcplk6-ghc-9.10.3 | grep publicsuffix
/nix/store/jnrk28d552wrc6cw8ck3q6x8zgvbb0zq-publicsuffix-list-0-unstable-2026-07-25
```
```console
$ nix why-depends /nix/store/bidxnrja5lch12iscmz8qf24v1b07gzr-ghc-9.10.3 /nix/store/n1axb0xwihqfzijxmcna23rnw8h9c8s3-publicsuffix-list-0-unstable-2026-06-24
/nix/store/bidxnrja5lch12iscmz8qf24v1b07gzr-ghc-9.10.3
└───/nix/store/dgn2b638vakc0didc043hzx2902w2x73-elfutils-0.195
    └───/nix/store/9gg2kw74rag1sjl2jl6qaddaisllpdip-curl-8.21.0
        └───/nix/store/z5kci0gxs7yw3b6h341r10jsmkmvz2wq-libpsl-0.21.5
            └───/nix/store/n1axb0xwihqfzijxmcna23rnw8h9c8s3-publicsuffix-list-0-unstable-2026-06-24
```
```console
$ nix why-depends /nix/store/2xi3cdc5hls8cxzml56dm4yzz7mcplk6-ghc-9.10.3 /nix/store/jnrk28d552wrc6cw8ck3q6x8zgvbb0zq-publicsuffix-list-0-unstable-2026-07-25
/nix/store/2xi3cdc5hls8cxzml56dm4yzz7mcplk6-ghc-9.10.3
└───/nix/store/6ppdi802js8s56d0nwxwi6jkdxpzqvv1-elfutils-0.195
    └───/nix/store/42ixphp7ffr0vc2pn0pwsmd28igrd0fh-curl-8.21.0
        └───/nix/store/1ww50zcsv4wbp5yz3ixcix4kjaicig6c-libpsl-0.21.5
            └───/nix/store/jnrk28d552wrc6cw8ck3q6x8zgvbb0zq-publicsuffix-list-0-unstable-2026-07-25
```
## Things done

- libpsl now checks `/etc/publicsuffix/public_suffix_list.dafsa` by default, falling back to the PSL included in the libpsl repo if none is present.
- A `publixsuffix-list-dafsa` package is added, which converts the existing `publicsuffix-list` package to the compressed format libpsl prefers. This is the behavior on most other distros
- A new NixOS module `publixsuffix-list` is added with options `options.networking.publicSuffixList.enable` (true by default) and `options.networking.publicSuffixList.package` (publixsuffix-list-dafsa by default)

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575126
base-commit: e6d781787108bf6155e66307af5eeeff2806c270
