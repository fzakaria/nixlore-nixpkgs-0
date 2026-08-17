From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] john: fix `7z2john` script
Date: Mon, 17 Aug 2026 03:17:27 +0000
Message-ID: <553511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553511
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it doesn't run.

```
> $ 7z2john.pl test.7z
Can't locate Compress/Raw/Lzma.pm in @INC (you may need to install the Compress::Raw::Lzma module) (@INC entries checked: /nix/store/cc9zsahxyx5my7bqid4dzkljw2dd9ygm-perl-5.42.0/lib/perl5/site_perl /nix/store/jsifli554jygbnl9502m3c8xhriwhsi7-perl5.42.0-Digest-MD4-1.9/lib/perl5/site_perl /nix/store/b6mjrcxq6lfr2h9ljggb48mwrcwv4v8v-perl5.42.0-Digest-SHA1-2.13/lib/perl5/site_perl /nix/store/8x0pgw4aib6pkqhb1ahy674rr510gd72-perl5.42.0-Getopt-Long-2.58/lib/perl5/site_perl /nix/store/n90rq0fvb6jis93imm4h31i8p3p3snv2-perl5.42.0-Compress-Raw-Lzma-2.206/lib/perl5/site_perl /nix/store/jb8p65ha66m8ia2svpv4hr20r9gakzp6-perl5.42.0-perl-ldap-0.68/lib/perl5/site_perl /nix/store/5kcc3ggkwydn1rj1m25y8ad9zw16lhwp-perl5.42.0-Convert-ASN1-0.34/lib/perl5/site_perl /nix/store/i17jy3glrin3jz4lpvb9jcrcpiqfg8j1-john-1.9.0-Jumbo-1-unstable-2026-07-07/lib/perl5/site_perl /usr/lib/perl5/5.42/site_perl /usr/share/perl5/site_perl /usr/lib/perl5/5.42/vendor_perl /usr/share/perl5/vendor_perl /usr/lib/perl5/5.42/core_perl /usr/share/perl5/core_perl) at /nix/store/i17jy3glrin3jz4lpvb9jcrcpiqfg8j1-john-1.9.0-Jumbo-1-unstable-2026-07-07/bin/.7z2john.pl-wrapped line 6.
BEGIN failed--compilation aborted at /nix/store/i17jy3glrin3jz4lpvb9jcrcpiqfg8j1-john-1.9.0-Jumbo-1-unstable-2026-07-07/bin/.7z2john.pl-wrapped line 6.
```

The fix is adding `perl` to `buildInputs` so it patches the shebang:

https://github.com/NixOS/nixpkgs/blob/11711e0a28c4d107dd631768a70ca4310606169c/doc/stdenv/stdenv.chapter.md?plain=1#L207

Seems it needs to also remain in `nativeBuildInputs`:

https://github.com/NixOS/nixpkgs/blob/11711e0a28c4d107dd631768a70ca4310606169c/doc/stdenv/stdenv.chapter.md?plain=1#L200

Same situation as `blast`:

https://github.com/NixOS/nixpkgs/blob/c313869feeeed19562c7b9333325afee507d2544/pkgs/by-name/bl/blast/package.nix#L93-L102

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553511
base-commit: b70e38b4aff712e3ba0aac88b67228a389087702
