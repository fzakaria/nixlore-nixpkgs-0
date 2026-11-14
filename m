From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Sat, 14 Nov 2026 04:12:27 +0000
Message-ID: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X3r0Day discovered that Emacs 31.1 did not adequately validate the contents of `.dir-locals.el` before executing code there.

Emacs 30.2 is unaffected.

A patch from Stefan Monnier is attached and will be included in our upcoming 31.2 release.

For full details on the vulnerability please see
<https://debbugs.gnu.org/82213>.

 Notes:
 - Commit message taken verbatim from https://www.openwall.com/lists/oss-security/2026/11/11/7
 - No CVE assigned nor requested, see https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213#16
 - Verified that patched binary is not affected, by way of both PoCs on https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213#5
 - Also, applied https://github.com/emacsmirror/emacs/commit/5bf385dad6e5a2c2a9584252b99484cdbfeae66b.patch,
 to fix regression described here: https://lists.gnu.org/archive/html/emacs-devel/2026-11/msg00353.html

 Refs:
 - https://debbugs.gnu.org/cgi/bugreport.cgi?bug=82213
 - https://lists.gnu.org/archive/html/emacs-devel/2026-11/msg00300.html

Thanks to @jian-lin for reporting this privately to me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587956
base-commit: f3b7a585a1e09476dd570ec92e713804488ff6d2
