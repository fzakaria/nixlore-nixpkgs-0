From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Tue, 18 Aug 2026 15:51:32 +0000
Message-ID: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```console
$ du -sh /nix/store/f4akw5gcass763kipij6h74803dmx6i9-curl-8.21.0 /nix/store/ic20csi1jd9n3mf6whh6n75ys37qzdhp-krb5-1.22.2-lib /nix/store/mphbzgnpnpxfssvazl8r8rgm022m87qw-libssh2-1.11.1 /nix/store/akk9gn6mq32zk7sm80yq05y1lzv5fxi0-nghttp2-1.69.0-lib
920K    /nix/store/f4akw5gcass763kipij6h74803dmx6i9-curl-8.21.0
2.6M    /nix/store/ic20csi1jd9n3mf6whh6n75ys37qzdhp-krb5-1.22.2-lib
296K    /nix/store/mphbzgnpnpxfssvazl8r8rgm022m87qw-libssh2-1.11.1
212K    /nix/store/akk9gn6mq32zk7sm80yq05y1lzv5fxi0-nghttp2-1.69.0-lib
```
After:
```console
$ du -sh /nix/store/z4acr98qr76kxm4222iq22dcpfz9f6lp-curl-8.21.0                                                   
824K    /nix/store/z4acr98qr76kxm4222iq22dcpfz9f6lp-curl-8.21.0
```
`zlibSupport` still defaults to `true` (and `opensslSupport` still defaults to `zlibSupport`) as a cURL with any support for HTTPS has really fewer practical applications, so I chose to interpret "minimal" as meaning "with some HTTPS support".
EDIT: I've reverted the disabling of `http2Support`, the above derivation size are outdated (but should still give a rough idea of how "minimal" we're talking about)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553976
base-commit: 228d4ec0e294615c6ce1fe97d4b7a4bd0d4d4986
