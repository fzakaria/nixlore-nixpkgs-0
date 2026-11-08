From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nmap: update license from gpl2 to npsl
Date: Sun, 08 Nov 2026 04:47:26 +0000
Message-ID: <584828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584828
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108044726.5xbC0Gq8kexPc0Hf4zq4W6VRLWuz3KfpmjK9fslVGqU@z>

nmap switched from gpl2 to npsl as of 7.92.

> Nmap is distributed under the terms of the Nmap Public Source License ([annotated HTML version](https://nmap.org/npsl/npsl-annotated.html) / [plain text version](https://svn.nmap.org/nmap/LICENSE)). This license is based on the [GNU GPLv2](http://www.gnu.org/licenses/gpl-2.0.html), but with important additional terms, conditions, clarifications and exceptions. It also contains a warranty disclaimer and contributor agreement. We believe it is compliant with the [Open Source Definition](http://www.opensource.org/docs/definition.php), but we haven't gone through their certification process (which requires an attorney).
> The primary goals of this license are:
> - Keep Nmap free for the millions of individuals and organizations who depend on it.
> - Prohibit redistribution and use of Nmap within proprietary hardware and software products. This is because we fund the Nmap Project by selling a special [Nmap OEM license](https://nmap.org/oem/) for companies that wish to embed Nmap technology within their products. [Nmap OEM](https://nmap.org/oem/) also includes commercial support, indemnification, and custom Windows builds.
> - Keep the Nmap source code available for public review. This helps people understand how Nmap works and evaluate Nmap for security and code quality. Users are even encouraged to [submit patches that improve Nmap further](https://svn.nmap.org/nmap/HACKING).

as this comes with restrictions on distribution, i've unfortunately had to adjust it to be a non-free license.

- fedora called this out per [this mailing list post](https://lists.fedoraproject.org/archives/list/legal@lists.fedoraproject.org/thread/GZIDC4DHXZP67LFU7P2OT2AQVDJRHZ2M/), and keep it on their [not-allowed licenses list](https://docs.fedoraproject.org/en-US/legal/not-allowed-licenses/). they [pin their version](https://packages.fedoraproject.org/pkgs/nmap/nmap/) to the last gpl2-licensed version, 7.92.
- debian called this out per [this mailing list post](https://lists.debian.org/debian-legal/2022/09/msg00002.html).
- opensuse called this out per [this bug](https://bugzilla.opensuse.org/show_bug.cgi?id=1211571), and it's now marked as non-free. ~~it's [no longer available](https://software.opensuse.org/package/nmap) in their core repositories.~~ it's back, unsure why, but it's in factory/nonfree.

there is a bit of grayness with respect to where the licenses are standing, because the authors [seem open to adjusting to facilitate](https://github.com/nmap/nmap/issues/2199), however there has been no movement on this since 2025 and the version window that they offered (up to 7.95) has since passed. it's my opinion that given the restrictions it is no longer a free license. happy to hear other arguments.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## nixpkgs-review

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package nmap`
Commit: `a094e3df663bfd347114319a7249590eedf87ca2`

---
### `x86_64-linux`

  ✅ 1 package built:

- nmap

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584828
base-commit: 58e306b5f2c3a29b36227502219c6605fc576e38
