From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/10]_[25.05]_syncthing:_Prevent_test_from_failing_&_1.?= =?utf-8?q?29.5_=E2=86=92_1.30.0?=
Date: Sat, 20 Dec 2025 01:17:50 +0000
Message-ID: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request contains the following:

- A series of commits that prevents `syncthing.tests.syncthing-many-devices` from failing to build after we update to Syncthing version 1.29.7. This includes:

    - A partial backport of the f34483be5ee2418a563545a56743b7b59c549935 from #410569

    - A backport of 2ebf757637f970a551227bf82f0c45484a6297ea (nixos/tests/syncthing: move tests to folder) and dffad9dff3a71cd916322b807bc3a31af6bd09b8 (nixos/tests/syncthing: disable syncthing-many-devices test) from #446197

    - A full backport of #467122

- One commit that fixes the formatting of some `.nix` files.

- A series of commits that update Syncthing. This includes:

    - A full backport of #404643

    - A full backport of #422910

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/eb0bb2d4f60bcb56fe2b076052dfaccba2af2d77/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes
>
> In addition, major package version updates with breaking changes are also acceptable for:
> - ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
> - ✔️ Security critical applications, such as `firefox` and `chromium`

The series of commits that prevents `syncthing.tests.syncthing-many-devices` from failing to build is the opposite of a braking change. It exists specifically to prevent breaking changes from happening.

The series of commits that update Syncthing from version 1.29.5 to version 1.30.0 is a different story. In order to determine whether or not those changes were acceptable for backporting, I looked at the release notes for Syncthing version [1.29.6](https://github.com/syncthing/syncthing/releases/tag/v1.29.6), [1.29.7](https://github.com/syncthing/syncthing/releases/tag/v1.29.7) and [1.30.0](https://github.com/syncthing/syncthing/releases/tag/v1.30.0). For the most part, those release notes talk about new features, bugfixes and internal changes. That being said, there was something in the version 1.29.6 release notes that stuck out to me:

> - chore(syncthing): remove support for TLS 1.2 sync connections by \[at]calmh in [#10064](https://github.com/syncthing/syncthing/pull/10064)

That particular change is tricky. It’s a breaking change because it prevents devices running Syncthing version 1.29.6+ from connecting to devices that run old versions of Syncthing that don’s support TLS version 1.3. At the same time, it is security related but (as far as I know) removing TLS version 1.2 support doesn’t actually fix any security vulnerabilities so is this really a security **fix**? It’s hard to say.

That being said, [support for TLS version 1.3 was added in Syncthing version 1.1.1 which was released in 2019.](https://github.com/syncthing/syncthing/releases/tag/v1.1.1) In order to build Syncthing version 1.1.1 with TLS version 1.3 support, you need a version of Go that supports TLS version 1.3. [The first version of Go that supported TLS version 1.3 was Go version 1.12 which was released in 2019.](https://go.dev/blog/go1.12)

Let’s say that you have a Syncthing device that’s still running a copy of Syncthing version 1.1.1 that was built with a Go version <1.12. In that situation, you would be running a version of Syncthing that has at least two known vulnerabilities:

- [CVE-2021-21404](https://www.cve.org/CVERecord?id=CVE-2021-21404)
- [CVE-2022-46165](https://www.cve.org/CVERecord?id=CVE-2022-46165)

Additionally, in that situation you would be using a version of Go that [has at least 99 known vulnerabilities](https://www.cvedetails.com/vulnerability-list/vendor_id-14185/product_id-29205/version_id-1035650/Golang-GO-1.11.13.html). I haven’t read through that complete list of security vulnerabilities, but I would say that in all likelihood at least some of them affect Syncthing. Just skimming through that list, I see a few different vulnerabilities that involve networking, and Syncthing is all about networking.

If someone really does have a Syncthing device that doesn’t support TLS 1.3, then it’s probably for the best if that device stops working. That way, they’ll be alerted to the fact that they really ought to update their old device.

So disabling TLS 1.3 isn’t really a security _fix_. It’s more of a security _feature_. I personally think that it would be within the spirit of the rules to backport such a security feature, but that’s just me.

---

There are some additional Syncthing update pull requests that I chose not to backport. Specifically, I chose to not backport the pull requests that update Syncthing to version 2.x. Version 2.x contains at least one breaking change that is not security related. [When upgrading from Syncthing version 1.x to Syncthing version 2.x, Syncthing will automatically do a database migration.](https://github.com/syncthing/syncthing/releases/tag/v2.0.12) While that database migration is happening, Syncthing REST API endpoints that normally return `application/json` data will return `text/plain` data. This can break scripts that expect those endpoints to always return `application/json` data (for example, see #465573).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `d3753561c0b01b8c4a4f8092f692454a684b42ea`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- qsyncthingtray
- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray
- syncthingtray-minimal

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472564
base-commit: ccad53cd79cf4cf3bc338805d007d68565e75bda
